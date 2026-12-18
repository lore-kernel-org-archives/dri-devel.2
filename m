Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF58E606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=NKiDFJ7l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FDD11135E1;
	Fri, 18 Dec 2026 11:15:41 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B06610E4CF
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=1HB+9FZYqyYvv2hYHc1384k8JiAsGTWx/KfzuXDoT3U=; t=1797592534; x=2112952534; 
 b=NKiDFJ7lgBfNcHUmUINloDqA62oCKwbs/5cV0bnpDgxRx3pz7IN6fiYRTB0k7mZ9lO4lM/HNzg0
 zhrX2QOp/zTVycnY0Kv5DSFEcwVyjr+fmNs+IrLiqAbZT/U6JfQUxtujLPsmv6RScMGLQW08lPoO5
 2NWcWPL6lyG16j1xzJtYW29jqL1geWR4VH+h7aEV/r70V5ZGcIU0uqqDIxWKil4VWXGwY2+2YdacR
 vqAXQPtQkapFZiX5wADUIcZVcBWg9yVWjcLViUfkO3JhlzKdni0/BK0AbQTIcXqlqMwMJ3wpnJXGg
 vFBGyA1LQlnSXDbmJhy3iYjib2KPrHQrl1hw==;
Received: from [179.105.94.163] (helo=[192.168.0.4])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xeVvt-00000007jRy-0d5E;
 Fri, 18 Dec 2026 12:15:29 +0100
Message-ID: <49c04c33-6f10-478a-841b-d46695f81ee2@igalia.com>
Date: Fri, 18 Dec 2026 08:15:24 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/vc4: plane: Don't log LBM and UPM allocation failures
 as errors
To: Roy <rongh7426@gmail.com>, Maxime Ripard <mripard@kernel.org>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261126103709.655707-1-rongh7426@gmail.com>
From: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Content-Language: en-US
Autocrypt: addr=mcanal@igalia.com; keydata=
 xsBNBGcCwywBCADgTji02Sv9zjHo26LXKdCaumcSWglfnJ93rwOCNkHfPIBll85LL9G0J7H8
 /PmEL9y0LPo9/B3fhIpbD8VhSy9Sqz8qVl1oeqSe/rh3M+GceZbFUPpMSk5pNY9wr5raZ63d
 gJc1cs8XBhuj1EzeE8qbP6JAmsL+NMEmtkkNPfjhX14yqzHDVSqmAFEsh4Vmw6oaTMXvwQ40
 SkFjtl3sr20y07cJMDe++tFet2fsfKqQNxwiGBZJsjEMO2T+mW7DuV2pKHr9aifWjABY5EPw
 G7qbrh+hXgfT+njAVg5+BcLz7w9Ju/7iwDMiIY1hx64Ogrpwykj9bXav35GKobicCAwHABEB
 AAHNIE1hw61yYSBDYW5hbCA8bWNhbmFsQGlnYWxpYS5jb20+wsCRBBMBCAA7FiEE+ORdfQEW
 dwcppnfRP/MOinaI+qoFAmcCwywCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQ
 P/MOinaI+qoUBQgAqz2gzUP7K3EBI24+a5FwFlruQGtim85GAJZXToBtzsfGLLVUSCL3aF/5
 O335Bh6ViSBgxmowIwVJlS/e+L95CkTGzIIMHgyUZfNefR2L3aZA6cgc9z8cfow62Wu8eXnq
 GM/+WWvrFQb/dBKKuohfBlpThqDWXxhozazCcJYYHradIuOM8zyMtCLDYwPW7Vqmewa+w994
 7Lo4CgOhUXVI2jJSBq3sgHEPxiUBOGxvOt1YBg7H9C37BeZYZxFmU8vh7fbOsvhx7Aqu5xV7
 FG+1ZMfDkv+PixCuGtR5yPPaqU2XdjDC/9mlRWWQTPzg74RLEw5sz/tIHQPPm6ROCACFls7A
 TQRnAsMsAQgAxTU8dnqzK6vgODTCW2A6SAzcvKztxae4YjRwN1SuGhJR2isJgQHoOH6oCItW
 Xc1CGAWnci6doh1DJvbbB7uvkQlbeNxeIz0OzHSiB+pb1ssuT31Hz6QZFbX4q+crregPIhr+
 0xeDi6Mtu+paYprI7USGFFjDUvJUf36kK0yuF2XUOBlF0beCQ7Jhc+UoI9Akmvl4sHUrZJzX
 LMeajARnSBXTcig6h6/NFVkr1mi1uuZfIRNCkxCE8QRYebZLSWxBVr3h7dtOUkq2CzL2kRCK
 T2rKkmYrvBJTqSvfK3Ba7QrDg3szEe+fENpL3gHtH6h/XQF92EOulm5S5o0I+ceREwARAQAB
 wsB2BBgBCAAgFiEE+ORdfQEWdwcppnfRP/MOinaI+qoFAmcCwywCGwwACgkQP/MOinaI+qpI
 zQf+NAcNDBXWHGA3lgvYvOU31+ik9bb30xZ7IqK9MIi6TpZqL7cxNwZ+FAK2GbUWhy+/gPkX
 it2gCAJsjo/QEKJi7Zh8IgHN+jfim942QZOkU+p/YEcvqBvXa0zqW0sYfyAxkrf/OZfTnNNE
 Tr+uBKNaQGO2vkn5AX5l8zMl9LCH3/Ieaboni35qEhoD/aM0Kpf93PhCvJGbD4n1DnRhrxm1
 uEdQ6HUjWghEjC+Jh9xUvJco2tUTepw4OwuPxOvtuPTUa1kgixYyG1Jck/67reJzMigeuYFt
 raV3P8t/6cmtawVjurhnCDuURyhUrjpRhgFp+lW8OGr6pepHol/WFIOQEg==
In-Reply-To: <20261126103709.655707-1-rongh7426@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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

Hi Roy,

I'm not quite fond of this change. I still believe that this error
provides useful information. Maybe drm_err_ratelimited()?

Best regards,
- Maíra

On 26/11/26 07:37, Roy wrote:
> vc4_plane_allocate_lbm() and vc6_plane_allocate_upm() run from the
> plane's atomic_check. When the line buffer memory or the BCM2712's
> unified pixel memory can't fit a new state, they return -ENOSPC, which
> is the expected way to reject a configuration that needs more of a
> limited resource than is free. They also print it with drm_err().
> 
> That lets the DRM master fill the kernel log with error messages just
> by testing configurations with DRM_MODE_ATOMIC_TEST_ONLY, as a
> compositor or an igt test probing plane limits does. On a Raspberry
> Pi 5, 1000 TEST_ONLY commits of 18 full-screen planes add 1000
> "*ERROR* Failed to allocate UPM entry: -28" records, and the same with
> the planes upscaled 2x adds 1000 "Failed to allocate LBM entry: -28"
> records.
> 
> Use drm_dbg_kms() for both, as is already done for running out of UPM
> handles in the same function. The messages are still there with
> drm.debug=0x04.
> 
> Tested on a Raspberry Pi 5 (Raspberry Pi OS kernel 6.18.39, with this
> change applied to its vc4 driver), counting /dev/kmsg records around
> 1000 TEST_ONLY commits that fail with -ENOSPC:
> - UPM: 1000 records before, 0 after
> - LBM: 1000 records before, 0 after
> - with drm.debug=0x04, both messages are printed from
>    vc4_plane_atomic_check
> 
> This change and its description were written with the help of an AI
> coding assistant (Claude); the testing above was done on real
> hardware.
> 
> Signed-off-by: Roy <rongh7426@gmail.com>
> ---
>   drivers/gpu/drm/vc4/vc4_plane.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vc4/vc4_plane.c b/drivers/gpu/drm/vc4/vc4_plane.c
> index 20c9fc9..81df567 100644
> --- a/drivers/gpu/drm/vc4/vc4_plane.c
> +++ b/drivers/gpu/drm/vc4/vc4_plane.c
> @@ -958,7 +958,7 @@ static int vc4_plane_allocate_lbm(struct drm_plane_state *state)
>   		spin_unlock_irqrestore(&vc4->hvs->mm_lock, irqflags);
>   
>   		if (ret) {
> -			drm_err(drm, "Failed to allocate LBM entry: %d\n", ret);
> +			drm_dbg_kms(drm, "Failed to allocate LBM entry: %d\n", ret);
>   			return ret;
>   		}
>   	} else {
> @@ -1028,7 +1028,7 @@ static int vc6_plane_allocate_upm(struct drm_plane_state *state)
>   							 0, 0);
>   			spin_unlock_irqrestore(&hvs->mm_lock, irqflags);
>   			if (ret) {
> -				drm_err(drm, "Failed to allocate UPM entry: %d\n", ret);
> +				drm_dbg_kms(drm, "Failed to allocate UPM entry: %d\n", ret);
>   				refcount_set(&refcount->refcount, 0);
>   				ida_free(&hvs->upm_handles, upm_handle);
>   				vc4_state->upm_handle[i] = 0;

