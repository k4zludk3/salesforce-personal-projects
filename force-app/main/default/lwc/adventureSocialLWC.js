import { LightningElement, api } from 'lwc';
import generateSocialMediaPosts from '@salesforce/apex/SocialMediaPostsController.generateSocialMediaPosts';

export default class AdventureSocialLWC extends LightningElement {
    @api recordId;
    
    linkedinPost = '';
    twitterPost = '';
    slackPost = '';
    error;
    showSpinner = false;

    async handleGeneratePosts() {
        this.showSpinner = true;
        this.error = undefined;
        this.linkedinPost = '';
        this.twitterPost = '';
        this.slackPost = '';

        try {
            const posts = await generateSocialMediaPosts({
                adventureActivityId: this.recordId
            });
            
            // Try to parse as JSON first
            try {
                const parsedPosts = JSON.parse(posts);
                this.linkedinPost = parsedPosts.linkedin || '';
                this.twitterPost = parsedPosts.twitter || '';
                this.slackPost = parsedPosts.slack || '';
            } catch (parseError) {
                // If parsing fails, treat the entire response as a single post
                // and distribute it among the platforms (this is a fallback)
                this.linkedinPost = posts;
                this.twitterPost = posts;
                this.slackPost = posts;
            }
        } catch (error) {
            this.error = error;
            console.error('Error generating social media posts:', JSON.stringify(error));
        } finally {
            this.showSpinner = false;
        }
    }
}
