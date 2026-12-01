Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2149B606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kTl+SXPe;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6YMWRC8H;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kTl+SXPe;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6YMWRC8H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EC3B10E0C4;
	Tue,  1 Dec 2026 08:49:08 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A98810E0C4
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:48:57 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 9B61322383;
 Tue,  1 Dec 2026 08:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796114935; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=X9HihZ2W42kAAmGIfNNSmeKsmcKT7JtsxG+jn7lFCqs=;
 b=kTl+SXPeXcwX5PJh8ua9spKSOY4MiXcGA/Mb5+sImtzfb5JLnmCnYlA5riH2S5R3UJZJ7e
 w+syLHgTkU4JON9pM8TjXNtWGe3rx/8LFFeHhISFvuFCmpU7WHXC60KZSCm1LcCnFH5x+Y
 9kFfU6xLPLbxxC5BbqOrHs8NGewJTok=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796114935;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=X9HihZ2W42kAAmGIfNNSmeKsmcKT7JtsxG+jn7lFCqs=;
 b=6YMWRC8HNWKfhqOgs1W+Vg1BwqCptQQY0TjNxaoEuNmjo57zoD9rf14CJrH9PX5Arcv2LJ
 owj7tyzzTZpwrCAA==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kTl+SXPe;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=6YMWRC8H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796114935; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=X9HihZ2W42kAAmGIfNNSmeKsmcKT7JtsxG+jn7lFCqs=;
 b=kTl+SXPeXcwX5PJh8ua9spKSOY4MiXcGA/Mb5+sImtzfb5JLnmCnYlA5riH2S5R3UJZJ7e
 w+syLHgTkU4JON9pM8TjXNtWGe3rx/8LFFeHhISFvuFCmpU7WHXC60KZSCm1LcCnFH5x+Y
 9kFfU6xLPLbxxC5BbqOrHs8NGewJTok=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796114935;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=X9HihZ2W42kAAmGIfNNSmeKsmcKT7JtsxG+jn7lFCqs=;
 b=6YMWRC8HNWKfhqOgs1W+Vg1BwqCptQQY0TjNxaoEuNmjo57zoD9rf14CJrH9PX5Arcv2LJ
 owj7tyzzTZpwrCAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CBEE5134E9;
 Tue,  1 Dec 2026 08:48:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id f1FDHvaJDmsWZwAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Tue, 01 Dec 2026 08:48:54 +0000
Message-ID: <7d14c4fb-cf18-4e67-aa37-ac0522f5d731@suse.de>
Date: Tue, 1 Dec 2026 09:48:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 1/9] drm/lease: Add a helper to tell whether a lease
 was revoked
To: Maxime Ripard <mripard@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>,
 Jocelyn Falempe <jfalempe@redhat.com>, =?UTF-8?Q?Jonas_=C3=85dahl?=
 <jadahl@redhat.com>, =?UTF-8?Q?Michel_D=C3=A4nzer?= <mdaenzer@redhat.com>,
 Pekka Paalanen <pekka.paalanen@collabora.com>,
 Sebastian Wick <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>,
 Victoria Brekenfeld <victoria@system76.com>, Xaver Hugl
 <xaver.hugl@kde.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261120-drm-reset-state-flag-v12-0-42d63d7417fc@kernel.org>
 <20261120-drm-reset-state-flag-v12-1-42d63d7417fc@kernel.org>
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
In-Reply-To: <20261120-drm-reset-state-flag-v12-1-42d63d7417fc@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.00 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; SUSPICIOUS_RECIPS(1.50)[];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; XM_UA_NO_VERSION(0.01)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 RCPT_COUNT_TWELVE(0.00)[19];
 FREEMAIL_TO(0.00)[kernel.org,linux.intel.com,gmail.com,ffwll.ch,bootlin.com]; 
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; DKIM_TRACE(0.00)[suse.de:+];
 TO_DN_SOME(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 RCVD_TLS_ALL(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
 RCVD_VIA_SMTP_AUTH(0.00)[]; TAGGED_RCPT(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email, suse.de:dkim,
 imap1.dmz-prg2.suse.org:rdns, imap1.dmz-prg2.suse.org:helo, suse.com:url]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Score: -12.00
X-Spam-Level: 
X-Rspamd-Queue-Id: 9B61322383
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

Am 20.11.26 um 14:10 schrieb Maxime Ripard:
> drm_lease_held() only answers whether a given object is part of a lease,
> and the answer can change from one call to the next. Code that needs to
> look at several objects in a row has no way to tell whether the lease it
> has been checking against is still around by the time it is done.
>
> Add a helper reporting whether a lease has been revoked, so that such
> code can bail out instead of acting on a lease that went away.
>
> Signed-off-by: Maxime Ripard <mripard@kernel.org>

Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>

There's a style comment below.

> ---
>   drivers/gpu/drm/drm_lease.c | 30 ++++++++++++++++++++++++++++++
>   include/drm/drm_auth.h      | 11 +++++++++++
>   include/drm/drm_lease.h     |  2 ++
>   3 files changed, 43 insertions(+)
>
> diff --git a/drivers/gpu/drm/drm_lease.c b/drivers/gpu/drm/drm_lease.c
> index 5d2cf724cbd7..f2370a9a18fc 100644
> --- a/drivers/gpu/drm/drm_lease.c
> +++ b/drivers/gpu/drm/drm_lease.c
> @@ -145,10 +145,38 @@ bool drm_lease_held(struct drm_file *file_priv, int id)
>   out:
>   	drm_master_put(&master);
>   	return ret;
>   }
>   
> +/*
> + * Checks whether the file is a lessee whose lease has been revoked. A
> + * lease is always revoked as a whole, but empty leases can also be
> + * created on purpose, so the revocation is tracked explicitly in
> + * drm_master rather than inferred from an empty lease.
> + */
> +bool drm_lease_revoked(struct drm_file *file_priv)
> +{
> +	struct drm_master *master;
> +	bool ret = false;
> +
> +	if (!file_priv)
> +		return false;
> +
> +	master = drm_file_get_master(file_priv);
> +	if (!master)
> +		return false;
> +
> +	if (master->lessor) {
> +		mutex_lock(&master->dev->mode_config.idr_mutex);
> +		ret = master->lease_revoked;
> +		mutex_unlock(&master->dev->mode_config.idr_mutex);

Style-wise, I'd use a scoped guard here.

Best regard
Thomas

> +	}
> +
> +	drm_master_put(&master);
> +	return ret;
> +}
> +
>   /*
>    * Given a bitmask of crtcs to check, reconstructs a crtc mask based on the
>    * crtcs which are visible through the specified file.
>    */
>   uint32_t drm_lease_filter_crtcs(struct drm_file *file_priv, uint32_t crtcs_in)
> @@ -315,10 +343,12 @@ static void _drm_lease_revoke(struct drm_master *top)
>   
>   		/* Evacuate the lease */
>   		idr_for_each_entry(&master->leases, entry, object)
>   			idr_remove(&master->leases, object);
>   
> +		master->lease_revoked = true;
> +
>   		/* Depth-first list walk */
>   
>   		/* Down */
>   		if (!list_empty(&master->lessees)) {
>   			master = list_first_entry(&master->lessees, struct drm_master, lessee_list);
> diff --git a/include/drm/drm_auth.h b/include/drm/drm_auth.h
> index 50131383ed81..b1962f197b05 100644
> --- a/include/drm/drm_auth.h
> +++ b/include/drm/drm_auth.h
> @@ -118,10 +118,21 @@ struct drm_master {
>   	 * Objects are leased all together in drm_lease_create(), and are
>   	 * removed all together when the lease is revoked.
>   	 */
>   	struct idr leases;
>   
> +	/**
> +	 * @lease_revoked:
> +	 *
> +	 * Whether the lease of this drm_master has been revoked. Since empty
> +	 * leases can be created on purpose, an empty &leases doesn't imply a
> +	 * revocation, so it has to be tracked explicitly. Never cleared once
> +	 * set: a revoked master cannot be leased anything again. Protected by
> +	 * &drm_device.mode_config's &drm_mode_config.idr_mutex.
> +	 */
> +	bool lease_revoked;
> +
>   	/**
>   	 * @lessee_idr:
>   	 *
>   	 * All lessees under this owner (only used where @lessor is NULL).
>   	 * Protected by &drm_device.mode_config's &drm_mode_config.idr_mutex.
> diff --git a/include/drm/drm_lease.h b/include/drm/drm_lease.h
> index 53545b4ca9ef..03f7ea36c37c 100644
> --- a/include/drm/drm_lease.h
> +++ b/include/drm/drm_lease.h
> @@ -18,10 +18,12 @@ void drm_lease_destroy(struct drm_master *lessee);
>   
>   bool drm_lease_held(struct drm_file *file_priv, int id);
>   
>   bool _drm_lease_held(struct drm_file *file_priv, int id);
>   
> +bool drm_lease_revoked(struct drm_file *file_priv);
> +
>   void drm_lease_revoke(struct drm_master *master);
>   
>   uint32_t drm_lease_filter_crtcs(struct drm_file *file_priv, uint32_t crtcs);
>   
>   int drm_mode_create_lease_ioctl(struct drm_device *dev,
>

-- 
--
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)


