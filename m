Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49618606A336
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iooLFz/4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Cwo2NRA8;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iooLFz/4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Cwo2NRA8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9548B112084;
	Wed,  9 Dec 2026 09:33:40 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E0E810E173
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:33:28 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 996382235C;
 Wed,  9 Dec 2026 09:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796808806; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=/gXUFGtju98vs35f2XuPbfmzM78g1012jgecH+FU+PE=;
 b=iooLFz/4AD/SEwVNpaWpy1/t91EZZxyFuC5G5Vn5sTxGUEd/PhTANGofA2abyCPwofgoD6
 7WbTKdowwDHxmrwM6Vu2Ex5s7gKuDoLLNMMT8R0/SV+5SwJRUUk7eJUFBxfZC58I7rTwcE
 zSfW0Q6379Tke0+kFrqgviSy1nTytBg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796808806;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=/gXUFGtju98vs35f2XuPbfmzM78g1012jgecH+FU+PE=;
 b=Cwo2NRA8zD8XRuFrYGAoMdGWu2Zi7l3+v0hWBT1dEBtgIPiiasta2YjPjVArpiMXj3QjxZ
 7QbCOVEt2UI2irAQ==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b="iooLFz/4";
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Cwo2NRA8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796808806; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=/gXUFGtju98vs35f2XuPbfmzM78g1012jgecH+FU+PE=;
 b=iooLFz/4AD/SEwVNpaWpy1/t91EZZxyFuC5G5Vn5sTxGUEd/PhTANGofA2abyCPwofgoD6
 7WbTKdowwDHxmrwM6Vu2Ex5s7gKuDoLLNMMT8R0/SV+5SwJRUUk7eJUFBxfZC58I7rTwcE
 zSfW0Q6379Tke0+kFrqgviSy1nTytBg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796808806;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=/gXUFGtju98vs35f2XuPbfmzM78g1012jgecH+FU+PE=;
 b=Cwo2NRA8zD8XRuFrYGAoMdGWu2Zi7l3+v0hWBT1dEBtgIPiiasta2YjPjVArpiMXj3QjxZ
 7QbCOVEt2UI2irAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5DFDF134C6;
 Wed,  9 Dec 2026 09:33:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id N+A7D2YgGWuTUgAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Wed, 09 Dec 2026 09:33:26 +0000
Message-ID: <075c22a1-a794-480f-9bbd-7c7e24b939cb@suse.de>
Date: Wed, 9 Dec 2026 10:33:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
To: sashiko-reviews@lists.linux.dev, Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
 <sashiko-outbox-258397@kernel.org>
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
In-Reply-To: <sashiko-outbox-258397@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 XM_UA_NO_VERSION(0.01)[]; MX_GOOD(-0.01)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FREEMAIL_TO(0.00)[lists.linux.dev,gmail.com];
 MIME_TRACE(0.00)[0:+]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 ARC_NA(0.00)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; DKIM_TRACE(0.00)[suse.de:+];
 TO_DN_SOME(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 RCVD_TLS_ALL(0.00)[];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MID_RHS_MATCH_FROM(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:url, bootlin.com:url, suse.de:dkim,
 imap1.dmz-prg2.suse.org:rdns, imap1.dmz-prg2.suse.org:helo]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 996382235C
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



Am 09.12.26 um 10:29 schrieb sashiko-bot@kernel.org:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] drm/vkms: vkms_modeset_init() before drm_vblank_init() skips
>    vblank reset

This can be fixed by moving drm_mode_config_reset() from [1] to right 
behind drm_vblank_init().  And keeping the _reset() independent from the 
pipeline setup is a good idea in general.

[1] 
https://elixir.bootlin.com/linux/v7.3.4/source/drivers/gpu/drm/vkms/vkms_output.c#L118

> - [High] drm/vkms: LIFO teardown frees dev->vblank before
>    vkms_wb_cleanup_job()
> - [High] drm/vkms: dev->vblank freed before writeback cleanup during
>    teardown
> --
>
> commit 168c9ac394096e0966348100b36c44b663df5739
> Author: Oarora Etimis <oaroraetimis@gmail.com>
>
> drm/vkms: init vblank after modeset
>
> This commit moves drm_vblank_init() after vkms_modeset_init() in
> vkms_create() so that drmm teardown cancels vblank timers before freeing
> the CRTCs.
>
>> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
>> index 28b99511f186e..6b44ad9cecadf 100644
>> --- a/drivers/gpu/drm/vkms/vkms_drv.c
>> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
>> @@ -192,6 +192,10 @@ int vkms_create(struct vkms_config *config)
>>   		goto out_devres;
>>   	}
>>   
>> +	ret = vkms_modeset_init(vkms_device);
>> +	if (ret)
>> +		goto out_devres;
>> +
>>   	ret = drm_vblank_init(&vkms_device->drm,
>>   			      vkms_config_get_num_crtcs(config));
>>   	if (ret) {
> [Severity: High]
> Does calling vkms_modeset_init() before drm_vblank_init() skip
> drm_crtc_vblank_reset() for every CRTC?
>
> vkms_modeset_init() calls vkms_output_init(), which ends with
> drm_mode_config_create_initial_state().  Inside
> drm_mode_config_crtc_create_state(), drm_crtc_vblank_reset() is only
> called when drm_dev_has_vblank() is true (dev->num_crtcs != 0).
>
> Because drm_vblank_init() has not run yet, dev->num_crtcs is 0 and
> dev->vblank is later allocated with refcount and offdelay_ms both 0.  A
> wait-vblank ioctl on a disabled CRTC then enables vblank on a zeroed mode
> instead of returning -EINVAL, and drm_vblank_put() skips disabling it.
>
> This leaves vblank->enabled stuck true with a stopped timer, so later
> drm_crtc_vblank_on() skips __enable_vblank() and subsequent page flips
> hang until flip_done times out.  Calling drm_vblank_init() after creating
> the CRTCs and before drm_mode_config_create_initial_state() avoids this.
>
> [Severity: High]
> Can moving drm_vblank_init() after vkms_modeset_init() cause a
> use-after-free of dev->vblank during drm_writeback_connector_cleanup()?
>
> drm_managed_release() runs release actions and frees drmm allocations in
> reverse order.  With this change, drm_vblank_init_release() runs and
> dev->vblank is freed before drm_connector_cleanup_action() tears down
> wb_connector, while dev->num_crtcs remains non-zero.
>
> If a writeback job is still queued at the final drm_dev_put(),
> drm_writeback_connector_cleanup() calls vkms_wb_cleanup_job() ->
> vkms_set_composer(vkms_output, false) -> drm_crtc_vblank_put().
> drm_vblank_put() then touches freed dev->vblank and may re-arm its timer.
>
> [Severity: High]
> Can an in-flight vkms_composer_worker() also trigger a use-after-free on
> dev->vblank after drm_vblank_init() is moved after vkms_modeset_init()?
>
> vkms_output_init() allocates composer_workq with
> drmm_alloc_ordered_workqueue() before drm_vblank_init() runs, so
> drm_managed_release() frees dev->vblank before destroying composer_workq.
>
> CPU0                          kworker
> drm_managed_release()
>    drm_vblank_init_release()
>    free dev->vblank
>                                vkms_composer_worker()
>                                  drm_writeback_signal_completion()
>                                    ...
>                                    vkms_wb_cleanup_job()
>                                      drm_crtc_vblank_put()
>                                        <-- use-after-free
>    destroy_workqueue(...)
>
> When vkms_wb_cleanup_job() runs from job->cleanup_work after dev->vblank
> has been freed, vkms_set_composer(vkms_output, false) calls
> drm_vblank_put() on freed memory and can re-arm vblank->disable_timer.
>

-- 
--
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)


