Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3D3606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PP/J3XVa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0Fb48Ofy;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PP/J3XVa;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0Fb48Ofy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D29A10E05C;
	Wed, 16 Dec 2026 08:24:04 +0000 (UTC)
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0B3A10E05C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:23:52 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 5953B1F387;
 Wed, 16 Dec 2026 08:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797409431; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=14d+iHLL8bibhLrK+JhY9kJeMJxobbvE3Qb9e9G30GA=;
 b=PP/J3XVa9Hrx4/lns4pj/H4GRFf5MY9nOBOZN67mN83ZXK1RoEJnUYOVn2dVzd+nUAXdfb
 IZLk+nKxXTwFmKS0dsxnLXjfSsj6jkBeV6x5TirbgmaUWpUpV6TYSv/u0OYCCud2x8KBOP
 YZ/VrY0kgBGjI1j3HU77Yh+NYEOFVaQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797409431;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=14d+iHLL8bibhLrK+JhY9kJeMJxobbvE3Qb9e9G30GA=;
 b=0Fb48OfyrESSB3J8fGYOqop/ui9eTC7Uo41rCo6teC28fkAjZ+xGn75pTnTxRkARmq97fm
 Ty8OHgK1vRFH9EAA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b="PP/J3XVa";
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=0Fb48Ofy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797409431; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=14d+iHLL8bibhLrK+JhY9kJeMJxobbvE3Qb9e9G30GA=;
 b=PP/J3XVa9Hrx4/lns4pj/H4GRFf5MY9nOBOZN67mN83ZXK1RoEJnUYOVn2dVzd+nUAXdfb
 IZLk+nKxXTwFmKS0dsxnLXjfSsj6jkBeV6x5TirbgmaUWpUpV6TYSv/u0OYCCud2x8KBOP
 YZ/VrY0kgBGjI1j3HU77Yh+NYEOFVaQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797409431;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=14d+iHLL8bibhLrK+JhY9kJeMJxobbvE3Qb9e9G30GA=;
 b=0Fb48OfyrESSB3J8fGYOqop/ui9eTC7Uo41rCo6teC28fkAjZ+xGn75pTnTxRkARmq97fm
 Ty8OHgK1vRFH9EAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4237913505;
 Wed, 16 Dec 2026 08:23:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id L6m3L5VKImuwKAAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Wed, 16 Dec 2026 08:23:49 +0000
Message-ID: <07adec98-ea1b-45f0-b55f-3f69b8d3444f@suse.de>
Date: Wed, 16 Dec 2026 09:23:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] include/drm/drm_print.h: Consolidate printk prefixes at
 runtime to save rodata
To: jim.cromie@gmail.com,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261215-drm-err-shrink-v1-1-5a985ef13379@gmail.com>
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
In-Reply-To: <20261215-drm-err-shrink-v1-1-5a985ef13379@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5953B1F387
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.00 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; SUSPICIOUS_RECIPS(1.50)[];
 DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; XM_UA_NO_VERSION(0.01)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 FREEMAIL_TO(0.00)[gmail.com,linux.intel.com,kernel.org,ffwll.ch];
 MIME_TRACE(0.00)[0:+]; TO_DN_SOME(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 ARC_NA(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DKIM_TRACE(0.00)[suse.de:+];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCVD_TLS_ALL(0.00)[];
 MID_RHS_MATCH_FROM(0.00)[]; TAGGED_RCPT(0.00)[];
 RCPT_COUNT_SEVEN(0.00)[7]; RCVD_VIA_SMTP_AUTH(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email, suse.de:dkim,
 imap1.dmz-prg2.suse.org:helo, imap1.dmz-prg2.suse.org:rdns, suse.com:url]
X-Spam-Level: 
X-Spam-Score: -13.00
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

Am 15.12.26 um 23:46 schrieb Jim Cromie via B4 Relay:
> From: Jim Cromie <jim.cromie@gmail.com>
>
> Measured before/after on x86_64 (v7.4-rc7, b0-dd config:
> CONFIG_DRM=y, CONFIG_DRM_I915=y, CONFIG_DRM_BOCHS=y,
> CONFIG_DRM_VIRTIO_GPU=y, CONFIG_DYNAMIC_DEBUG=y,
> CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE=y, CONFIG_DRM_AMDGPU=n,
> CONFIG_DRM_ACCEL=n):
>
>    vmlinux `size`:
>      text: 28486961 -> 28484136 (-2825)
>      data:  8749366 ->  8667494 (-81872)
>      dec:  38458635 -> 38373938 (-84697, -82.7 KB)
>    vmlinux ELF .rodata: 7202894 -> 7121006 (-81888, -80.0 KB)
>    drivers/gpu/drm/built-in.a (433 objs):
>      .rodata: 771011 -> 746618 (-24393, -23.8 KB)
>      .text:  2992038 -> 2993516 (+1478)
>    drivers/gpu/drm/i915/built-in.a (323 objs):
>      .rodata: 611184 -> 592366 (-18818, -18.4 KB)
>      .text:  2379174 -> 2380368 (+1194)
>
> In non-debug DRM logging (drm_info, drm_notice, drm_warn, drm_err,
> their _once and _ratelimited variants, and DRM_DEV_ERROR), the
> preprocessor prepends "[drm] " and "*ERROR* " to the format string at
> every callsite. Because concatenation happens at compile time, those
> prefix strings are replicated across object files. Across
> drivers/gpu/drm/, there are 2,432 non-debug callsites, with 656 (27.0%)
> in drivers/gpu/drm/i915/.
>
> Eliminate compile-time prefix concatenation by passing raw format
> strings to a new __drm_dev_printk() helper that omits the caller origin
> and calls __drm_dev_vprintk(). Prepend "*ERROR* " once at runtime inside
> __drm_dev_vprintk() when the level parameter is KERN_ERR. Add
> __drm_printk_once() and __drm_printk_ratelimited() wrappers, update
> drm_warn_ratelimited() to use the ratelimited wrapper, and adapt
> DRM_DEV_INFO() and DRM_DEV_ERROR() (dropping its now-redundant error
> prefix) as well as __drm_err() to avoid duplicate prefixes.
>
> This preserves existing "[drm] " and "[drm] *ERROR* " dmesg formatting
> without adding caller symbol suffixes.
>
> Signed-off-by: Jim Cromie <jim.cromie@gmail.com>

I was skeptical at first,  because turning RO data structures into 
Turing complete code is usually a bad idea. But this change looks good.

Acked-by: Thomas Zimmermann <tzimmermann@suse.de>

Best regards
Thomas

> ---
> Build-tested on x86_64 (b0-dd config, CONFIG_DRM=y, CONFIG_DRM_I915=y,
> CONFIG_DRM_ACCEL=n). Note that moving DRM_DEV_INFO() and DRM_DEV_ERROR()
> to __drm_dev_printk() also drops the caller origin suffix from those
> deprecated macros.
> ---
>   drivers/gpu/drm/drm_print.c | 36 ++++++++++++++++++------
>   include/drm/drm_print.h     | 67 +++++++++++++++++++++++++++++----------------
>   2 files changed, 71 insertions(+), 32 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_print.c b/drivers/gpu/drm/drm_print.c
> index 86cef1a37678..82d199ffadbc 100644
> --- a/drivers/gpu/drm/drm_print.c
> +++ b/drivers/gpu/drm/drm_print.c
> @@ -187,24 +187,26 @@ static void __drm_dev_vprintk(const struct device *dev, const char *level,
>   			      struct va_format *vaf)
>   {
>   	const char *prefix_pad = prefix ? " " : "";
> +	const char *err_prefix = (level && level[0] == KERN_SOH_ASCII &&
> +				  level[1] == '3') ? "*ERROR* " : "";
>   
>   	if (!prefix)
>   		prefix = "";
>   
>   	if (dev) {
>   		if (origin)
> -			dev_printk(level, dev, "[" DRM_NAME ":%ps]%s%s %pV",
> -				   origin, prefix_pad, prefix, vaf);
> +			dev_printk(level, dev, "[" DRM_NAME ":%ps]%s%s %s%pV",
> +				   origin, prefix_pad, prefix, err_prefix, vaf);
>   		else
> -			dev_printk(level, dev, "[" DRM_NAME "]%s%s %pV",
> -				   prefix_pad, prefix, vaf);
> +			dev_printk(level, dev, "[" DRM_NAME "]%s%s %s%pV",
> +				   prefix_pad, prefix, err_prefix, vaf);
>   	} else {
>   		if (origin)
> -			printk("%s" "[" DRM_NAME ":%ps]%s%s %pV",
> -			       level, origin, prefix_pad, prefix, vaf);
> +			printk("%s" "[" DRM_NAME ":%ps]%s%s %s%pV",
> +			       level, origin, prefix_pad, prefix, err_prefix, vaf);
>   		else
> -			printk("%s" "[" DRM_NAME "]%s%s %pV",
> -			       level, prefix_pad, prefix, vaf);
> +			printk("%s" "[" DRM_NAME "]%s%s %s%pV",
> +			       level, prefix_pad, prefix, err_prefix, vaf);
>   	}
>   }
>   
> @@ -331,6 +333,22 @@ void drm_dev_printk(const struct device *dev, const char *level,
>   }
>   EXPORT_SYMBOL(drm_dev_printk);
>   
> +void __drm_dev_printk(const struct device *dev, const char *level,
> +		      const char *format, ...)
> +{
> +	struct va_format vaf;
> +	va_list args;
> +
> +	va_start(args, format);
> +	vaf.fmt = format;
> +	vaf.va = &args;
> +
> +	__drm_dev_vprintk(dev, level, NULL, NULL, &vaf);
> +
> +	va_end(args);
> +}
> +EXPORT_SYMBOL(__drm_dev_printk);
> +
>   void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
>   		   enum drm_debug_category category, const char *format, ...)
>   {
> @@ -360,7 +378,7 @@ void __drm_err(const char *format, ...)
>   	vaf.fmt = format;
>   	vaf.va = &args;
>   
> -	__drm_dev_vprintk(NULL, KERN_ERR, __builtin_return_address(0), "*ERROR*", &vaf);
> +	__drm_dev_vprintk(NULL, KERN_ERR, __builtin_return_address(0), NULL, &vaf);
>   
>   	va_end(args);
>   }
> diff --git a/include/drm/drm_print.h b/include/drm/drm_print.h
> index 0805903c093b..f6a51bf9d0d8 100644
> --- a/include/drm/drm_print.h
> +++ b/include/drm/drm_print.h
> @@ -507,6 +507,9 @@ static inline struct drm_printer drm_line_printer(struct drm_printer *p,
>   __printf(3, 4)
>   void drm_dev_printk(const struct device *dev, const char *level,
>   		    const char *format, ...);
> +__printf(3, 4)
> +void __drm_dev_printk(const struct device *dev, const char *level,
> +		      const char *format, ...);
>   struct _ddebug;
>   __printf(4, 5)
>   void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
> @@ -521,7 +524,7 @@ void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
>    * @fmt: printf() like format string.
>    */
>   #define DRM_DEV_ERROR(dev, fmt, ...)					\
> -	drm_dev_printk(dev, KERN_ERR, "*ERROR* " fmt, ##__VA_ARGS__)
> +	__drm_dev_printk(dev, KERN_ERR, fmt, ##__VA_ARGS__)
>   
>   /**
>    * DRM_DEV_ERROR_RATELIMITED() - Rate limited error output.
> @@ -546,7 +549,7 @@ void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
>   
>   /* NOTE: this is deprecated in favor of drm_info() or dev_info(). */
>   #define DRM_DEV_INFO(dev, fmt, ...)				\
> -	drm_dev_printk(dev, KERN_INFO, fmt, ##__VA_ARGS__)
> +	__drm_dev_printk(dev, KERN_INFO, fmt, ##__VA_ARGS__)
>   
>   /* NOTE: this is deprecated in favor of drm_info_once() or dev_info_once(). */
>   #define DRM_DEV_INFO_ONCE(dev, fmt, ...)				\
> @@ -611,41 +614,59 @@ static inline struct device *__drm_to_dev(const struct drm_device *drm)
>   }
>   
>   /* Helper for struct drm_device based logging. */
> -#define __drm_printk(drm, level, type, fmt, ...)			\
> -	dev_##level##type(__drm_to_dev(drm), "[drm] " fmt, ##__VA_ARGS__)
> +#define __drm_printk(drm, level, fmt, ...)                        \
> +	__drm_dev_printk(__drm_to_dev(drm), KERN_##level, fmt, ##__VA_ARGS__)
> +
> +#define drm_info(drm, fmt, ...)                                 \
> +	__drm_printk((drm), INFO, fmt, ##__VA_ARGS__)
>   
> +#define drm_notice(drm, fmt, ...)                               \
> +	__drm_printk((drm), NOTICE, fmt, ##__VA_ARGS__)
>   
> -#define drm_info(drm, fmt, ...)					\
> -	__drm_printk((drm), info,, fmt, ##__VA_ARGS__)
> +#define drm_warn(drm, fmt, ...)                                 \
> +	__drm_printk((drm), WARNING, fmt, ##__VA_ARGS__)
>   
> -#define drm_notice(drm, fmt, ...)				\
> -	__drm_printk((drm), notice,, fmt, ##__VA_ARGS__)
> +#define drm_err(drm, fmt, ...)                                  \
> +	__drm_printk((drm), ERR, fmt, ##__VA_ARGS__)
>   
> -#define drm_warn(drm, fmt, ...)					\
> -	__drm_printk((drm), warn,, fmt, ##__VA_ARGS__)
>   
> -#define drm_err(drm, fmt, ...)					\
> -	__drm_printk((drm), err,, "*ERROR* " fmt, ##__VA_ARGS__)
> +#define __drm_printk_once(drm, level, fmt, ...)                 \
> +({                                                              \
> +	static bool __print_once __read_mostly;                 \
> +	if (!__print_once) {                                    \
> +		__print_once = true;                            \
> +		__drm_printk(drm, level, fmt, ##__VA_ARGS__);   \
> +	}                                                       \
> +})
>   
> +#define drm_info_once(drm, fmt, ...)                            \
> +	__drm_printk_once((drm), INFO, fmt, ##__VA_ARGS__)
>   
> -#define drm_info_once(drm, fmt, ...)				\
> -	__drm_printk((drm), info, _once, fmt, ##__VA_ARGS__)
> +#define drm_notice_once(drm, fmt, ...)                          \
> +	__drm_printk_once((drm), NOTICE, fmt, ##__VA_ARGS__)
>   
> -#define drm_notice_once(drm, fmt, ...)				\
> -	__drm_printk((drm), notice, _once, fmt, ##__VA_ARGS__)
> +#define drm_warn_once(drm, fmt, ...)                            \
> +	__drm_printk_once((drm), WARNING, fmt, ##__VA_ARGS__)
>   
> -#define drm_warn_once(drm, fmt, ...)				\
> -	__drm_printk((drm), warn, _once, fmt, ##__VA_ARGS__)
> +#define drm_err_once(drm, fmt, ...)                             \
> +	__drm_printk_once((drm), ERR, fmt, ##__VA_ARGS__)
>   
> -#define drm_err_once(drm, fmt, ...)				\
> -	__drm_printk((drm), err, _once, "*ERROR* " fmt, ##__VA_ARGS__)
>   
> +#define __drm_printk_ratelimited(drm, level, fmt, ...)                  \
> +({                                                                      \
> +	static DEFINE_RATELIMIT_STATE(_rs,                              \
> +				      DEFAULT_RATELIMIT_INTERVAL,       \
> +				      DEFAULT_RATELIMIT_BURST);         \
> +				                                        \
> +	if (__ratelimit(&_rs))                                          \
> +		__drm_printk(drm, level, fmt, ##__VA_ARGS__);           \
> +})
>   
> -#define drm_err_ratelimited(drm, fmt, ...)				\
> -	__drm_printk((drm), err, _ratelimited, "*ERROR* " fmt, ##__VA_ARGS__)
> +#define drm_err_ratelimited(drm, fmt, ...)                              \
> +	__drm_printk_ratelimited((drm), ERR, fmt, ##__VA_ARGS__)
>   
>   #define drm_warn_ratelimited(drm, fmt, ...)				\
> -	__drm_printk((drm), warn, _ratelimited, fmt, ##__VA_ARGS__)
> +	__drm_printk_ratelimited((drm), WARNING, fmt, ##__VA_ARGS__)
>   
>   
>   #define drm_dbg_core(drm, fmt, ...)					\
>
> ---
> base-commit: a7adef83e9f82291b13f1fa9b6effbb06c2d925d
> change-id: 20261215-drm-err-shrink-cc08d75a433c
>
> Best regards,

-- 
--
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)


