import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["container", "content", "title"]
    static values = { unreadUrl: String }

    connect() {
        // Check if we're on the messages page and close popup if so
        this.checkAndCloseOnMessagesPage()

        // Restore state from sessionStorage if it exists
        const chatUrl = sessionStorage.getItem('activeChatUrl')
        const isMinimized = sessionStorage.getItem('chatMinimized') === 'true'
        const isOpen = sessionStorage.getItem('chatOpen') === 'true'
        const wasClosed = sessionStorage.getItem('chatOpen') === 'false'

        if (isOpen && chatUrl && !this.isOnMessagesPage()) {
            this.restoreChat(chatUrl, isMinimized)
        } else if (!wasClosed && this.hasUnreadUrlValue && this.unreadUrlValue && !this.isOnMessagesPage()) {
            // Auto-open unread conversation ONLY if user hasn't explicitly closed the popup
            this.restoreChat(this.unreadUrlValue, false)
            sessionStorage.setItem('chatOpen', 'true')
            sessionStorage.setItem('chatMinimized', 'false')
            sessionStorage.setItem('activeChatUrl', this.unreadUrlValue)
        } else {
            this.close()
        }

        // Listen for turbo stream updates to scroll bottom
        document.addEventListener("turbo:before-stream-render", (event) => {
            const target = event.detail.newElement.getAttribute("target")
            if (target && target.includes("_messages") && this.containerTarget.style.display !== "none") {
                setTimeout(() => this.scrollToBottom(), 100)
            }
        })

        // Listen for page navigation to close popup on messages page
        document.addEventListener("turbo:load", () => {
            this.checkAndCloseOnMessagesPage()
        })
    }

    isOnMessagesPage() {
        return window.location.pathname === '/conversations' ||
            window.location.pathname.startsWith('/conversations/')
    }

    checkAndCloseOnMessagesPage() {
        if (this.isOnMessagesPage()) {
            this.close()
        }
    }

    open(event) {
        if (event) event.preventDefault()
        const target = event?.currentTarget
        const url = target ? target.getAttribute("href") : sessionStorage.getItem('activeChatUrl')
        const method = target ? (target.getAttribute("data-turbo-method") || target.getAttribute("data-method") || "get") : "get"

        if (!url) return

        this.containerTarget.style.display = "flex"
        this.containerTarget.classList.remove('minimized')
        this.contentTarget.innerHTML = '<div class="text-center py-5">Loading conversation...</div>'

        sessionStorage.setItem('activeChatUrl', url)
        sessionStorage.setItem('chatOpen', 'true')
        sessionStorage.setItem('chatMinimized', 'false')

        const fetchOptions = {
            method: method.toUpperCase(),
            headers: {
                "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]')?.content,
                "Accept": "text/html"
            }
        }

        if (method.toLowerCase() === "post") {
            fetch(url, fetchOptions)
                .then(response => {
                    if (response.redirected) {
                        sessionStorage.setItem('activeChatUrl', response.url)
                        return fetch(response.url).then(r => r.text())
                    }
                    return response.text()
                })
                .then(html => this.loadContent(html))
        } else {
            fetch(url)
                .then(response => response.text())
                .then(html => this.loadContent(html))
        }
    }

    restoreChat(url, isMinimized) {
        this.containerTarget.style.display = "flex"
        if (isMinimized) this.containerTarget.classList.add('minimized')

        fetch(url)
            .then(response => response.text())
            .then(html => this.loadContent(html))
    }

    toggleMinimize(event) {
        // Prevent toggle if clicking close button
        if (event && event.target.classList.contains('close-chat')) return

        if (event) event.stopPropagation()
        this.containerTarget.classList.toggle('minimized')
        sessionStorage.setItem('chatMinimized', this.containerTarget.classList.contains('minimized'))
    }

    loadContent(html) {
        const parser = new DOMParser()
        const doc = parser.parseFromString(html, 'text/html')
        const messagesArea = doc.querySelector('.messages-area')
        if (messagesArea) {
            this.contentTarget.innerHTML = messagesArea.innerHTML
            this.scrollToBottom()
            this.setupForm()

            // Update header title
            const title = doc.querySelector('.messages-header h4')?.innerText
            if (title && this.hasTitleTarget) this.titleTarget.innerText = title
        } else {
            this.contentTarget.innerHTML = '<div class="alert alert-danger">Could not load conversation</div>'
        }
    }

    scrollToBottom() {
        const container = this.contentTarget.querySelector('.messages-container')
        if (container) {
            container.scrollTop = container.scrollHeight
        }
    }

    setupForm() {
        const form = this.contentTarget.querySelector('form')
        if (form) {
            form.addEventListener('submit', () => {
                setTimeout(() => this.scrollToBottom(), 100)
            })
        }
    }

    close() {
        this.containerTarget.style.display = "none"
        sessionStorage.setItem('chatOpen', 'false')
        sessionStorage.removeItem('activeChatUrl')
        sessionStorage.removeItem('chatMinimized')
    }
}
