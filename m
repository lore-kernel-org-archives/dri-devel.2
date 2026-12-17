Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61257606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ozBWB22e;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mzLLlBOH;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZKkDsuGJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DVveVShy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C04A510E2CB;
	Thu, 17 Dec 2026 07:42:14 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8994910E2CB
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:42:03 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 4767B21C73;
 Thu, 17 Dec 2026 07:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797493321; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=X4qrhq66kM1Pu1zk8uhol2LbWshmsOp9Az810xzSmyw=;
 b=ozBWB22eS3sZlmYgHcxY7z/9+sUvlpikr2ny7ehd7ZkGqi3FK6IDJ0pMQqpz2jKrYbCUaD
 iqrcJhguNfHi4FFbRYmuncsr63Cd5pjJ1TP4hfa1sXRx0/8FdKH/SYVKpu8m9D/zM2Iikc
 a7d9RMKZUx678xNLA3UzMkU/kTk34Hw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797493321;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=X4qrhq66kM1Pu1zk8uhol2LbWshmsOp9Az810xzSmyw=;
 b=mzLLlBOHDZctiF6uYZwCxtO/zJnmqE0qvQnkpWj/iTqRZJrtffGpOyoU3jawqkOcH0wNXB
 8Yt1NSvt2SqHaqAA==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=ZKkDsuGJ;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=DVveVShy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797493320; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=X4qrhq66kM1Pu1zk8uhol2LbWshmsOp9Az810xzSmyw=;
 b=ZKkDsuGJuoL4cUDLADcIWDyzXfUUM5x1NWhtQ0v5qTFRv4Ia9jZoK0w1nQT+aTt2pRT0Rw
 edQbzG+IwEwI353618ea0GcRbl2I8za3kPW9uThMUza40blLles7CRZmMnV1SWjB7S2TAR
 LWd4M6PbNlALl4S+Wb1nLytP8d9n4go=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797493320;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=X4qrhq66kM1Pu1zk8uhol2LbWshmsOp9Az810xzSmyw=;
 b=DVveVShybatnHZiWhwsT/4DMfc59U6YpLVWBNp2SmeAjotLOsJrL71ZyhODT2ZInpwkOV5
 fAfharsgPE2XtgAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E53671348F;
 Thu, 17 Dec 2026 07:41:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id zZS3M0eSI2tHawAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Thu, 17 Dec 2026 07:41:59 +0000
Message-ID: <a117c75b-76c6-4b6d-bb48-db86964e739f@suse.de>
Date: Thu, 17 Dec 2026 08:41:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/8] drm/damage: Add framebuffer damage iterator
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev,
 "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
References: <20261216160334.63561-1-tzimmermann@suse.de>
 <20261216160334.63561-4-tzimmermann@suse.de>
 <sashiko-outbox-273443@kernel.org>
Content-Language: en-US
From: Thomas Zimmermann <tzimmermann@suse.de>
Autocrypt: addr=tzimmermann@suse.de; keydata=
 xsBNBFs50uABCADEHPidWt974CaxBVbrIBwqcq/WURinJ3+2WlIrKWspiP83vfZKaXhFYsdg
 XH47fDVbPPj+d6tQrw5lPQCyqjwrCPYnq3WlIBnGPJ4/jreTL6V+qfKRDlGLWFjZcsrPJGE0
 BeB5BbqP5erN1qylK9i3gPoQjXGhpBpQYwRrEyQyjuvk+Ev0K1Jc5tVDeJAuau3TGNgah4Yc
 hdHm3bkPjz9EErV85RwvImQ1dptvx6s7xzwXTgGAsaYZsL8WCwDaTuqFa1d1jjlaxg6+tZsB
 9GluwvIhSezPgnEmimZDkGnZRRSFiGP8yjqTjjWuf0bSj5rUnTGiyLyRZRNGcXmu6hjlABEB
 AAHNJ1Rob21hcyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPsLAjgQTAQgAOAIb
 AwULCQgHAgYVCgkICwIEFgIDAQIeAQIXgBYhBHIX+6yM6c9jRKFo5WgNwR1TC3ojBQJftODH
 AAoJEGgNwR1TC3ojx1wH/0hKGWugiqDgLNXLRD/4TfHBEKmxIrmfu9Z5t7vwUKfwhFL6hqvo
 lXPJJKQpQ2z8+X2vZm/slsLn7J1yjrOsoJhKABDi+3QWWSGkaGwRJAdPVVyJMfJRNNNIKwVb
 U6B1BkX2XDKDGffF4TxlOpSQzdtNI/9gleOoUA8+jy8knnDYzjBNOZqLG2FuTdicBXblz0Mf
 vg41gd9kCwYXDnD91rJU8tzylXv03E75NCaTxTM+FBXPmsAVYQ4GYhhgFt8S2UWMoaaABLDe
 7l5FdnLdDEcbmd8uLU2CaG4W2cLrUaI4jz2XbkcPQkqTQ3EB67hYkjiEE6Zy3ggOitiQGcqp
 j//OwE0EWznS4AEIAMYmP4M/V+T5RY5at/g7rUdNsLhWv1APYrh9RQefODYHrNRHUE9eosYb
 T6XMryR9hT8XlGOYRwKWwiQBoWSDiTMo/Xi29jUnn4BXfI2px2DTXwc22LKtLAgTRjP+qbU6
 3Y0xnQN29UGDbYgyyK51DW3H0If2a3JNsheAAK+Xc9baj0LGIc8T9uiEWHBnCH+RdhgATnWW
 GKdDegUR5BkDfDg5O/FISymJBHx2Dyoklv5g4BzkgqTqwmaYzsl8UxZKvbaxq0zbehDda8lv
 hFXodNFMAgTLJlLuDYOGLK2AwbrS3Sp0AEbkpdJBb44qVlGm5bApZouHeJ/+n+7r12+lqdsA
 EQEAAcLAdgQYAQgAIAIbDBYhBHIX+6yM6c9jRKFo5WgNwR1TC3ojBQJftOH6AAoJEGgNwR1T
 C3ojVSkIALpAPkIJPQoURPb1VWjh34l0HlglmYHvZszJWTXYwavHR8+k6Baa6H7ufXNQtThR
 yIxJrQLW6rV5lm7TjhffEhxVCn37+cg0zZ3j7zIsSS0rx/aMwi6VhFJA5hfn3T0TtrijKP4A
 SAQO9xD1Zk9/61JWk8OysuIh7MXkl0fxbRKWE93XeQBhIJHQfnc+YBLprdnxR446Sh8Wn/2D
 Ya8cavuWf2zrB6cZurs048xe0UbSW5AOSo4V9M0jzYI4nZqTmPxYyXbm30Kvmz0rYVRaitYJ
 4kyYYMhuULvrJDMjZRvaNe52tkKAvMevcGdt38H4KSVXAylqyQOW5zvPc4/sq9c=
In-Reply-To: <sashiko-outbox-273443@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4767B21C73
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-14.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 XM_UA_NO_VERSION(0.01)[]; MX_GOOD(-0.01)[];
 MIME_TRACE(0.00)[0:+];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 ARC_NA(0.00)[]; TO_DN_SOME(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RCVD_TLS_ALL(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 RCPT_COUNT_FIVE(0.00)[5]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[];
 URIBL_BLOCKED(0.00)[suse.de:email,suse.de:dkim,suse.com:url,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:url,suse.de:email,suse.de:dkim];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -14.50
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 16.12.26 um 17:16 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] drm: userspace cannot pass empty damage for zero-upload
>    panning

That would be another patch to enable empty damage clipping lists.

> - [Low] drm: drm_atomic_helper_fb_damage_iter_init() ignores
>    ignore_damage_clips

That's intentional.

> - [Low] drm/tests: zero-area clip in outside-fb damage KUnit tests
> --
>
> commit 146010ec898862f0e39d205f3b38bd3876ccdf3b
> Author: Thomas Zimmermann <tzimmermann@suse.de>
>
> drm/damage: Add framebuffer damage iterator
>
> This commit adds struct drm_atomic_helper_fb_damage_iter and its helper
> functions to iterate over framebuffer damage without considering plane
> state, reimplements drm_atomic_helper_damage_iter on top of it, and adds
> KUnit tests for the new iterator.
>
>> diff --git a/drivers/gpu/drm/drm_damage_helper.c b/drivers/gpu/drm/drm_damage_helper.c
>> index 557a4bcd7c31a..ded73dbd49ab1 100644
>> --- a/drivers/gpu/drm/drm_damage_helper.c
>> +++ b/drivers/gpu/drm/drm_damage_helper.c
> [ ... ]
>
>> +void drm_atomic_helper_fb_damage_iter_init(struct drm_atomic_helper_fb_damage_iter *iter,
>> +					   const struct drm_plane_state *plane_state)
>> +{
>> +	memset(iter, 0, sizeof(*iter));
>> +
>> +	if (!plane_state || !plane_state->fb)
>> +		return;
>> +
>> +	iter->fb = plane_state->fb;
>> +
>> +	iter->clips = (struct drm_rect *)drm_plane_get_damage_clips(plane_state);
>> +	iter->num_clips = drm_plane_get_damage_clips_count(plane_state);
>> +
>> +	if (!iter->clips)
>> +		iter->full_update = true;
>> +}
> [Severity: Medium]
> How can userspace pass empty damage to skip uploads during panning?
>
> The commit message says compatible userspace should set empty damage when
> framebuffer data did not change.  Omitting FB_DAMAGE_CLIPS or passing blob
> ID 0 leaves fb_damage_clips NULL (reset on every commit in
> __drm_atomic_helper_plane_duplicate_state()), which sets full_update here.
>
> Creating a zero-length blob also fails with -EINVAL in
> drm_property_create_blob(), and passing a zero-area drm_mode_rect fails
> with -EINVAL in drm_atomic_plane_check().  Every panning commit therefore
> either triggers a full framebuffer upload or fails with -EINVAL.
>
> [ ... ]
>
>> @@ -247,11 +345,10 @@ drm_atomic_helper_damage_iter_init(struct drm_atomic_helper_damage_iter *iter,
>>   	iter->plane_src.x2 = (src.x2 >> 16) + !!(src.x2 & 0xFFFF);
>>   	iter->plane_src.y2 = (src.y2 >> 16) + !!(src.y2 & 0xFFFF);
>>   
>> -	if (!iter->clips || state->ignore_damage_clips ||
>> -	    !drm_rect_equals(&state->src, &old_state->src)) {
>> -		iter->clips = NULL;
>> -		iter->num_clips = 0;
>> -		iter->full_update = true;
>> +	if (state->ignore_damage_clips || !drm_rect_equals(&state->src, &old_state->src)) {
>> +		iter->iter.clips = NULL;
>> +		iter->iter.num_clips = 0;
>> +		iter->iter.full_update = true;
>>   	}
>>   }
> [Severity: Low]
> Should plane_state->ignore_damage_clips be handled in
> drm_atomic_helper_fb_damage_iter_init() instead of only here?
>
> Callers of drm_atomic_helper_fb_damage_iter_init() or
> drm_atomic_helper_fb_damage_merged() currently ignore ignore_damage_clips
> and get partial clips instead of a full framebuffer update.  Checking it in
> drm_atomic_helper_fb_damage_iter_init() keeps both helpers consistent.
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/tests/drm_damage_helper_test.c b/drivers/gpu/drm/tests/drm_damage_helper_test.c
>> index 0df2e1a54b0df..1da26d401d5ae 100644
>> --- a/drivers/gpu/drm/tests/drm_damage_helper_test.c
>> +++ b/drivers/gpu/drm/tests/drm_damage_helper_test.c
> [ ... ]
>
>> +static void drm_test_fb_damage_iter_single_damage_outside_fb(struct kunit *test)
>> +{
>> +	struct drm_damage_mock *mock = test->priv;
>> +	struct drm_atomic_helper_fb_damage_iter iter;
>> +	struct drm_property_blob damage_blob;
>> +	struct drm_mode_rect damage;
>> +	struct drm_rect clip;
>> +	u32 num_hits = 0;
>> +
>> +	/* Damage clip outside framebuffer geometry */
>> +	set_damage_clip(&damage,
>> +			mock->fb.width, mock->fb.height,
>> +			mock->fb.width, mock->fb.height);
> [Severity: Low]
> Does this clip actually test rejecting damage outside the framebuffer?
>
> Because x1 == x2 and y1 == y2, the rectangle has zero area and fails
> drm_rect_visible() on its own, so the test passes even if
> drm_atomic_helper_fb_damage_iter_next() does not clip against the
> framebuffer dimensions.
>
> The same zero-area clip is used in
> drm_test_fb_damage_iter_damage_one_outside() below.  Passing a non-empty
> rectangle outside the framebuffer (such as mock->fb.width + 20 and
> mock->fb.height + 20) would test bounds clipping properly.
>

-- 
--
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)


