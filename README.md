# Deckflag Live Chat

A tag template that adds the [Deckflag](https://deckflag.com) live chat to your website. Visitors write in the chat, and people on your team answer from a Telegram group. Every answer comes from a person.

The template is free. The chat is a paid service: $12 a month, or $120 if you pay by the year. One plan covers up to 10 sites and any number of people. The first month is free: you add a card at the end of the setup, and the first payment is taken when the month ends, unless you cancel before it. We don't sell in the United States and its territories yet.

You need a site key from Deckflag. If you don't have one yet, [set up the chat](https://deckflag.com/start) first.

Not affiliated with Google or Telegram.

## Add the chat

1. In your Deckflag dashboard, open **Settings** and copy the **Site key**. It starts with `st_`.
2. In Tag Manager, open **Templates**. Under **Tag Templates**, click **Search Gallery**, choose **Deckflag Live Chat** and click **Add to workspace**.
3. Open **Tags**, click **New**, choose **Deckflag Live Chat** as the tag type and paste the site key.
4. Click **Triggering**, pick **All Pages** and save the tag.
5. Click **Preview** and check the chat on your site. Then click **Submit** to publish the container.

The chat appears only at the website address from your Deckflag settings and on its subdomains.

## Turn it off

Pause or delete the tag, then publish the container. The template adds nothing else to your site, so there's nothing to clean up. To remove the template too, delete it under **Templates**.

## Permissions

| Permission | Why |
| --- | --- |
| Injects scripts: `https://deckflag.com/embed.js?site=*` | Loads the chat. This is the only permission. |

The template itself reads nothing from the page and stores nothing. The chat sets no cookies and saves nothing in the browser until a visitor opens it. Then it keeps a random code that finds the conversation again, what has been read and the chat's settings. Your team sees which page a visitor writes from, the site that brought them, their language and whether they're on a phone. The full list is in the [privacy policy](https://deckflag.com/privacy).

## Consent

The chat saves nothing in the browser until a visitor opens it. If it still has to wait for consent, open the tag and go to **Advanced Settings > Consent Settings**. Choose **Require additional consent for tag to fire** and add the consent type your banner uses for chats, such as `functionality_storage`. For the trigger, use the event your consent tool sends after the visitor agrees.

## Pages that change without a reload

Keep the **All Pages** trigger. The chat stays on the screen while the pages change. If the tag fires again, the page still has one chat.

## Content Security Policy

If your policy uses a nonce, Tag Manager passes it on to the chat script. The chat also connects to our server and shows images from it: [what to allow](https://deckflag.com/docs/code#security-policy).

## Help

Write to [hello@deckflag.com](mailto:hello@deckflag.com) or open an issue in this repository.

Google Tag Manager is a trademark of Google LLC.
