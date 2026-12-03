Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA71606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DIPimtv9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Q1veRI14;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BxC/w4mb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uAplqeys
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F7AC112A00;
	Thu,  3 Dec 2026 16:44:35 +0000 (UTC)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EF451129FB;
 Thu,  3 Dec 2026 16:44:23 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id BAA6C5BD40;
 Thu,  3 Dec 2026 16:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796316262; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=mqfNrX4GObdaY2VZ2zVhY5BoGT/84227/Wr3+CuNhM0=;
 b=DIPimtv9zJGx+H0SCY+A8sGSFQkoJfsdEzMLYULAKTAB6Lh3HJTVox0KpaoW0OS/I2oOuo
 4ClLcHXVZ3KN1JhmBcj/G3UPuD/mjq53qVh9Zm+3vtIt2TdPKU5k9dlqysqy/qHOBJO51i
 cGXsdXvydGNdvb5Sk7qQvRn84Gma0zY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796316262;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=mqfNrX4GObdaY2VZ2zVhY5BoGT/84227/Wr3+CuNhM0=;
 b=Q1veRI14vyHXfTBTouuqIUoRWN4Yy48Ywiqf1DfxFgcxbZh/fO5EuItaEAjy5QzqM0aehB
 dkOXSUXfvLhbdNAA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796316260; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=mqfNrX4GObdaY2VZ2zVhY5BoGT/84227/Wr3+CuNhM0=;
 b=BxC/w4mbA6j6/A+PIBEOhMhOqcWUWv2IvDMlN+gzBV6njJGX/jLiyLrkSATOQglRvRBSFL
 GnkOyHZEZL/8zcvips0fLZCMZiVVnL+gdeX2Ghr7Nhks/OPLNL84Ov9z6qHZwrovE/i6QP
 Plfo6HNfxlnUZ0ktI5Z8UMkKi3BN49E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796316260;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=mqfNrX4GObdaY2VZ2zVhY5BoGT/84227/Wr3+CuNhM0=;
 b=uAplqeys5rE30ezO9bnwPbZn/EUVeZwiBwAUTsoENT5FBG2DZRiUp7JSNRxGNZkLFyvybi
 cRvgR9Zr5V8rIBDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3F5491348F;
 Thu,  3 Dec 2026 16:44:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id YYaENmOcEWuCKwAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Thu, 03 Dec 2026 16:44:20 +0000
Message-ID: <6ff6d43b-fa7e-475b-b15c-6854f7da189d@suse.de>
Date: Thu, 3 Dec 2026 17:44:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v3] drm/i915/display: Handle struct
 drm_plane_state.ignore_damage_clips
To: =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: ville.syrjala@intel.com, rodrigo.vivi@intel.com,
 jani.nikula@linux.intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, sashiko-reviews@lists.linux.dev,
 Javier Martinez Canillas <javierm@redhat.com>
References: <20261124084108.528317-1-tzimmermann@suse.de>
 <axGPkHDdBjGRyfjK@intel.com>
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
In-Reply-To: <axGPkHDdBjGRyfjK@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 XM_UA_NO_VERSION(0.01)[]; RCPT_COUNT_TWELVE(0.00)[13];
 ARC_NA(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 MIME_TRACE(0.00)[0:+]; FREEMAIL_ENVRCPT(0.00)[gmail.com];
 RCVD_TLS_ALL(0.00)[]; TO_DN_SOME(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[intel.com,linux.intel.com,ursulin.net,gmail.com,ffwll.ch,lists.freedesktop.org,lists.linux.dev,redhat.com];
 RCVD_COUNT_TWO(0.00)[2]; RCVD_VIA_SMTP_AUTH(0.00)[];
 MID_RHS_MATCH_FROM(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email, imap1.dmz-prg2.suse.org:helo,
 suse.com:url]
X-Spam-Score: -13.29
X-Spam-Level: 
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

Am 03.12.26 um 16:49 schrieb Ville Syrjälä:
> On Tue, Nov 24, 2026 at 09:40:01AM +0100, Thomas Zimmermann wrote:
>> Call drm_atomic_helper_check_plane_damage() in plane_atomic_check()
>> before copying the damage information to guarantees that ignore_damage_clips
>> from struct drm_plane_state has the correct value. Although i915 does not
>> directly modify or use the flag, DRM's damage iterator will soon rely on
>> it.
>>
>> As a side effect, if the CRTC has been marked for a full modeset before
>> the call to drm_atomic_helper_check_plane_damage() happens, the plane now
>> ignores all damage clips and does a full update.
>>
>> Git commit 35ed38d58257 ("drm: Allow drivers to indicate the damage
>> helpers to ignore damage clips") introduced ignore_damage_clips to
>> selectively ignore damage clipping for certain framebuffer changes. The
>> mode-setting pipeline can disabled damage clippings for an atomic commit
>> by setting ignore_damage_clips in struct drm_plane_state. The atomic
>> commit will then do a full display update.
>>
>> Future directions: there's currently a multitude of options that affect
>> damage clipping; with different places seeing different state. In order
>> to unify this, drm_atomic_helper_check_plane_state() will soon evaluate
>> all options in a single place and set ignore_damage_clips accordingly. All
>> later stages of the mode-setting pipeline will only look at this field.
>>
>> v3:
>> - fix the call to drm_atomic_helper_check_plane_state()
>> - use primary-CRTC's plane state (Sashiko)
>> - note full-plane updates in commit description
>> v2:
>> - move _check_plane_damage() before reading damage first time (Sashiko)
>> - expand commit description
>>
>> Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
>> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
>> ---
>>   drivers/gpu/drm/i915/display/intel_plane.c | 10 +++++++++-
>>   1 file changed, 9 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
>> index d23de0f34e4b..058e92f383e4 100644
>> --- a/drivers/gpu/drm/i915/display/intel_plane.c
>> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
>> @@ -955,7 +955,7 @@ static int plane_atomic_check(struct intel_atomic_state *state,
>>   		intel_atomic_get_new_plane_state(state, plane);
>>   	const struct intel_plane_state *old_plane_state =
>>   		intel_atomic_get_old_plane_state(state, plane);
>> -	const struct intel_plane_state *new_primary_crtc_plane_state;
>> +	struct intel_plane_state *new_primary_crtc_plane_state;
>>   	const struct intel_plane_state *old_primary_crtc_plane_state;
>>   	struct intel_crtc *crtc = intel_crtc_for_pipe(display, plane->pipe);
>>   	const struct intel_crtc_state *old_crtc_state =
>> @@ -978,6 +978,14 @@ static int plane_atomic_check(struct intel_atomic_state *state,
>>   		old_primary_crtc_plane_state = old_plane_state;
>>   	}
>>   
>> +	/*
>> +	 * Prepare plane-damage state before using it; do this on all
>> +	 * display versions to keep the underlying DRM plane state in
>> +	 * good shape.
>> +	 */
>> +	drm_atomic_helper_check_plane_damage(&state->base,
>> +					     &new_primary_crtc_plane_state->uapi);
> This seems to be making assumptions about what the
> hardware/driver aims to do with the damage. And we don't
> even know yet whether a full modeset is going to happen
> or not, so this more or less just adding checks that we
> anyway have to repeat later.
>
> I also really dislike the fact that the helper is now messing
> with the actual uapi provided blob. IMO nothing but the
> direct uapi facing code should ever mutate the uapi state.
>
> In general I think the entire damage helper is rather
> overengineered. All we really want is a trivial
>
> for_each_damage_rect
> 	drm_rect_union()
>
> to get the full uapi damage, and then we can do with it as
> we wish. I have a local branch where I'm rewriting our PSR
> selective fetch stuff and there I used just such a simple
> approach.
>
> So, I suspect this wouldn't actually break anything, but
> it's not really doing anything useful either. And as
> mentioned I think the "mutate the uapi state in the helper"
> approach is very wrong.

That's not working now and it never will. The damage is nothing more 
than a hint from userspace. We already have plenty of exceptions, as you 
know. And the worst part is that state is currently inconsistent across 
different steps of the modeset.  Specifically when we commit a state, we 
should already know what to do. Instead the damage-handling code keeps 
on evaluating the old plane state to detect damage. The current 
situation is quite a mess.

If you really want something special for i915, maybe fork the damage 
logic. All the other drivers would be better off with a refactored approach.

Best regards
Thomas


>
>> +
>>   	intel_plane_copy_uapi_plane_damage(new_plane_state,
>>   					   old_primary_crtc_plane_state,
>>   					   new_primary_crtc_plane_state);
>>
>> base-commit: 401a3e7b64d174c4f2b256b035de716c7b79bdc1
>> -- 
>> 2.56.1

-- 
--
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)


