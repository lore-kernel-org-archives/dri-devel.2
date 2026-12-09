Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9686C606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ALws1Fz+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFD411121CA;
	Wed,  9 Dec 2026 11:43:50 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 593E41121FD
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 11:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=0/ANV1wbBH9DUgLnJmQBp7kczu6zzopr2aZB7haflLc=; t=1796816625; x=2112176625; 
 b=ALws1Fz+J1kElEALrHRgfv5WU12A/PCuRE0lXffTEXnJAVfTGrrEyCx3yppmVaM7EaxkWivPhj3
 f4V4oD9qXC2vW4wOJsb24xM0tPEk4mCdYTM4ABvtiS+6hyl2LWW0Gh71pet2QiqE07K9bABa6od+7
 MaaWy7V+oOHnMX3L7NXyhyffDTtrO6eT+NtUu56F+DHhw25X1CaPCNQdUaqjBvnMFi03Y7biv7qCV
 T3zXe2voIH2EI7TD2rJhblp/Z42NdkgFTiONcW3gY7YZJHmRrdm5o9FKWWFBGlDDcxYWY612Y8EeL
 K2CtIoJSot4aKIF10DwPaG/5aiD3QUkL8KPg==;
Received: from [179.105.94.163] (helo=[192.168.0.4])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xbG5F-00000003tSD-02ZS;
 Wed, 09 Dec 2026 12:43:41 +0100
Message-ID: <61150b23-cf93-4575-a7ad-2d7467eddfa8@igalia.com>
Date: Wed, 9 Dec 2026 08:43:35 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/v3d: Release out-syncs when extension parsing fails
To: Yige Jiang <yigejiang86@gmail.com>, Melissa Wen <mwen@igalia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Xuanzhe Yu <xuanzheyu6@gmail.com>,
 stable@vger.kernel.org
References: <20261208051021.17816-1-yigejiang86@gmail.com>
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
In-Reply-To: <20261208051021.17816-1-yigejiang86@gmail.com>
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

Hi Yige,

On 08/12/26 02:10, Yige Jiang wrote:
> v3d_get_extensions() walks the extension chain of a submit ioctl. A
> DRM_V3D_EXT_ID_MULTI_SYNC extension makes v3d_get_multisync_post_deps()
> allocate se->out_syncs and take a reference on every out-sync syncobj.
> If a later extension in the same chain is rejected, for instance because
> its id is unknown, v3d_get_extensions() returns an error while se still
> holds that array and those references.
> 
> v3d_submit_cpu_ioctl() releases them on that path through its error
> labels, but v3d_submit_cl_ioctl(), v3d_submit_tfu_ioctl() and
> v3d_submit_csd_ioctl() return the error directly. The array and the
> syncobj references are leaked on every such call, so a render node
> client can make the kernel leak memory without bound and keep the
> referenced syncobjs alive forever.
> 
> Jump to the existing fail_submit label instead, so that
> v3d_submit_put_post_deps() releases them. It only touches se->out_syncs
> once se->out_sync_count has been set, which happens after the array is
> fully populated, so this is also safe when the multisync extension
> itself is the one that failed.
> 
> This was found by an LLM-assisted static analysis tool under
> development, which reported it on the TFU path; the CL and CSD paths
> were found by inspection. A reproducer confirmed the leak under QEMU
> with no kernel change, and that this patch fixes it. Not tested on V3D
> hardware.

Unneeded paragraph. This information goes to the "Notes" section.

> 
> Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> 
> Notes:
>      How this was made: the bug was found by an LLM-assisted static analysis
>      tool under development; the patch and changelog were drafted with an AI
>      coding assistant, and I have reviewed and tested them.
>      
>      A reproducer is available and will be sent to the maintainers
>      privately, per Documentation/process/security-bugs.rst; it is not
>      posted here.
>      
>      Testing (arm64, QEMU virt, device tree V3D 4.2 node backed by guest
>      RAM, kmemleak enabled; 4096 failing SUBMIT_TFU calls made by an
>      unprivileged process):
>        v7.4-rc6 (292ac9b693fa), without this patch: unreclaimable slab
>          +33428 kB; kmemleak: 4086 unreferenced objects allocated from
>          v3d_get_extensions() <- v3d_submit_tfu_ioctl()
>        v7.4-rc6 with this patch: +0 kB, no kmemleak reports
>        v7.3.7 without this patch: +33408 kB, 4085 kmemleak reports
>        Control run (same multisync extension, then an invalid BO handle so
>        the ioctl fails later and goes through fail_submit): +164..172 kB,
>        no kmemleak reports, with and without the patch.
>      Not tested on V3D hardware.
> 
>   drivers/gpu/drm/v3d/v3d_submit.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_submit.c
> index fc85ad4defb7..d46ea20f06a0 100644
> --- a/drivers/gpu/drm/v3d/v3d_submit.c
> +++ b/drivers/gpu/drm/v3d/v3d_submit.c
> @@ -1105,7 +1105,7 @@ v3d_submit_cl_ioctl(struct drm_device *dev, void *data,
>   		ret = v3d_get_extensions(file_priv, args->extensions, &se, NULL);
>   		if (ret) {
>   			drm_dbg(dev, "Failed to get extensions.\n");
> -			return ret;
> +			goto fail_submit;

I would prefer if you call v3d_submit_put_post_deps() inside
v3d_get_extensions(). I believe it would make the code more readable.

Best regards,
- Maíra

>   		}
>   	}
>   
> @@ -1228,7 +1228,7 @@ v3d_submit_tfu_ioctl(struct drm_device *dev, void *data,
>   		ret = v3d_get_extensions(file_priv, args->extensions, &se, NULL);
>   		if (ret) {
>   			drm_dbg(dev, "Failed to get extensions.\n");
> -			return ret;
> +			goto fail_submit;
>   		}
>   	}
>   
> @@ -1332,7 +1332,7 @@ v3d_submit_csd_ioctl(struct drm_device *dev, void *data,
>   		ret = v3d_get_extensions(file_priv, args->extensions, &se, NULL);
>   		if (ret) {
>   			drm_dbg(dev, "Failed to get extensions.\n");
> -			return ret;
> +			goto fail_submit;
>   		}
>   	}
>   
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

