Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44263606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=fk0L9UP/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E4F610E2E4;
	Tue, 15 Dec 2026 11:25:24 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 281D710E2E4
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:25:18 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so525286f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1797333916; x=1797938716; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=K8U5K46OOxj0QjQNxvs6DkFGPy69gUVQhpWrbdH7gbk=;
 b=fk0L9UP/ZAq10JPHYGr39NpAvKVBeCmcvtZou+SECoSM+u+bHISnP/m3iTq/Lwao1L
 pPpKkbm+qx1xewKaOnSeTIw9pdwzC+XDaxUwyjhOh4cp2P6VtRl4sQckttNOPKcxiijz
 9l6/oKp0G3oxYCGDrpLpzAdGFX3ijqIXiu1k4MMSOe8ZkJeo1bx2P9Oy3fhRL0YUQ49+
 rbqU5iAayWhUdnadcqRpbXT8dOOc/m++BrKgfsb1lDPVFivvczvY9Jyj6WRO5ViWxAQE
 hUZQQNRdQOnYQhAnbGa83Dl9bOtASibHtKndtuEUVyWBuFPt+TXhDiwuohTlXLAuaBvk
 HsBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797333916; x=1797938716;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K8U5K46OOxj0QjQNxvs6DkFGPy69gUVQhpWrbdH7gbk=;
 b=SsMwqK4Fj1QXGGC01Gm2dxeVTVu6HEstC98RmkOSJp7xSVOHsLlPrIC7VB7IorMzDB
 4s4eYHg6cr1MmSdBqBrMX2KFYyJvlxvvqNGiLXYOadUXo5Mgd9SaQAbIEZIFM5ZnzRI0
 n/DCiyNCOQMnM52gTu4NQ5iYQgnboEokVxpmx3vKDFdIki8ImaNOKTCJ7yw4gQ4iYYRS
 tulfG3XtahtqjKXVVNNwkViByq79yhhSmnm51kNmA5NTKdJLmhM7V/7v/4q1I6R/9U6r
 JfHCVkC7CAS3E1Q5pMe4bKJVHnKm+ji2PJseOgt/2wdz/359GkugL9JxyOULDeyIVkkP
 fjkQ==
X-Gm-Message-State: AB4q+uGR+27k32M1hUEte99IKB0EfAq+ESxlPLCyZrd7OB/Da7stw+48
 ITCAd0pH+gDkAtXWiOmaJOJxfnYL6M8rfF5FvR9PJifSoja+19gFVzDpuWxNFKwcQ8c=
X-Gm-Gg: AZFdTZfEiHPEJPX74oJ1rww43mGZZUHti5tNPSXbM8JvlNw/iPgpcndIe0XnwQeuXQU
 G6YbURrsEcJueSX1vaGPD4ReFZ1clfBe9JmR4toPTIMAnx5kZ8G6wHDtPsqrgr10qbzz4CecQae
 8qSh38JBf1EWzLMrBUJvrTm2Q+MvD/4U8DhD2sGQr16Ej5GJu5cz+pR5OkGrdFK1hJ1dvZLP8kz
 BsUWSoratMkIFyk6d0XsSErOyL0aTSRPJP2AJCwmzd6u4F+woKZUS/EyOiOXkl0WpK8kgeH3cy4
 6KAeKCY6OCoyRyYfbElesUuNtG9YCKMH/gEFgT933VsME7Npj84ChUwvnU9CEtt8TnkZ5uXBnrI
 M80f3VXB44cLeB3Ohr3Rg2JbANeXXHgMW6EIcr0px/qC83/9WG16YvFZ9e/f0S5c7Iuk34wPaHz
 ypAt2x99ueo52K6LqhAAuYK6nW0DoXKtAIwKeOmwJGTfNjspiQBUn/tOVT1yVnVcNm1k2ayVy3p
 jjKujQgKW6DYb+RP5XY0fZjz+EJweBfbUzaKzzGMBhQWSiiNAgyRIAWMvMw+qVFAS1ZclVsNfZa
 3lFOWzpugC2w9hRvjhQK8Nh+z8pFkgUzkJINqijKH9jO0w==
X-Received: by 2002:a05:6000:2586:b0:4ce:a6cc:18d2 with SMTP id
 ffacd0b85a97d-4e923eda121mr3217820f8f.10.1797333916246; 
 Tue, 15 Dec 2026 03:25:16 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e96d7b33bdsm3348052f8f.8.2026.12.15.03.25.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 03:25:15 -0800 (PST)
Message-ID: <ca707851-b8d0-45cd-907e-848f88ab5431@ursulin.net>
Date: Tue, 15 Dec 2026 11:25:15 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm: Release the previous file owner from an RCU callback
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Emil Velikov <emil.l.velikov@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
References: <20261215-feat-drm-file-pid-rcu-v1-1-16ab249a68ef@linux.dev>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261215-feat-drm-file-pid-rcu-v1-1-16ab249a68ef@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 15/12/2026 06:24, Qiliang Yuan wrote:
> drm_file_update_pid() makes the process issuing an ioctl the owner of a
> DRM file when another process used it last, which happens with fds
> handed over by a display server or inherited across fork(). Lockless
> readers dereference the owner under RCU, so the previous pid may only
> be dropped after a grace period.
> 
> The update waits for that grace period with synchronize_rcu() inside
> the ioctl. When processes take turns on a shared fd, every ioctl that
> changes the owner blocks for milliseconds instead of taking about a
> microsecond.
> 
> Drop the previous owner from an RCU callback instead, and keep it as
> the owner if the callback cannot be allocated. Wait for the pending
> callbacks when the drm module is unloaded.
> 
> A parent and a forked child taking turns issuing DRM_IOCTL_GET_CAP on a
> shared virtio-gpu render node on a 32 vCPU VM, 100 round trips per run,
> median of the per-boot medians of 10 runs over 3 boots of each module,
> range of the per-boot medians in parentheses:
> 
>    operation             before (us)             after (us)      change
>    parent + child ioctl  7906.5 (7905.4-7906.6)  3.7 (3.5-3.9)  -99.95%

I *think* I thought about the ping-ping case when writing this, but 
AFAIR did not think it was a realistic. Since now this proves otherwise, 
but sashiko is quite unhappy with the first draft of the solution, I 
wonder how (un)acceptable it would be to simply allow virtio-gpu to opt 
out from owner updates?

Regards,

Tvrtko

> Fixes: 1c7a387ffef8 ("drm: Update file owner during use")
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>   drivers/gpu/drm/drm_drv.c  |  2 ++
>   drivers/gpu/drm/drm_file.c | 26 ++++++++++++++++++++++----
>   2 files changed, 24 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
> index 0cdc606af8d18..2e2fc088c8261 100644
> --- a/drivers/gpu/drm/drm_drv.c
> +++ b/drivers/gpu/drm/drm_drv.c
> @@ -1261,6 +1261,8 @@ static void drm_core_exit(void)
>   	drm_sysfs_destroy();
>   	WARN_ON(!xa_empty(&drm_minors_xa));
>   	drm_connector_ida_destroy();
> +	/* Wait for the old file owners queued by drm_file_update_pid() */
> +	rcu_barrier();
>   }
>   
>   static int __init drm_core_init(void)
> diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
> index ec820686b3021..9158ef0829e9f 100644
> --- a/drivers/gpu/drm/drm_file.c
> +++ b/drivers/gpu/drm/drm_file.c
> @@ -449,10 +449,24 @@ int drm_release(struct inode *inode, struct file *filp)
>   }
>   EXPORT_SYMBOL(drm_release);
>   
> +struct drm_file_old_pid {
> +	struct rcu_head rcu;
> +	struct pid *pid;
> +};
> +
> +static void drm_file_put_old_pid(struct rcu_head *rcu)
> +{
> +	struct drm_file_old_pid *old = container_of(rcu, struct drm_file_old_pid, rcu);
> +
> +	put_pid(old->pid);
> +	kfree(old);
> +}
> +
>   void drm_file_update_pid(struct drm_file *filp)
>   {
> +	struct drm_file_old_pid *old;
>   	struct drm_device *dev;
> -	struct pid *pid, *old;
> +	struct pid *pid;
>   
>   	/*
>   	 * Master nodes need to keep the original ownership in order for
> @@ -471,14 +485,18 @@ void drm_file_update_pid(struct drm_file *filp)
>   	if (pid == rcu_access_pointer(filp->pid))
>   		return;
>   
> +	/* The owner only feeds accounting, so keep the old one on failure */
> +	old = kmalloc_obj(*old);
> +	if (!old)
> +		return;
> +
>   	dev = filp->minor->dev;
>   	mutex_lock(&dev->filelist_mutex);
>   	get_pid(pid);
> -	old = rcu_replace_pointer(filp->pid, pid, 1);
> +	old->pid = rcu_replace_pointer(filp->pid, pid, 1);
>   	mutex_unlock(&dev->filelist_mutex);
>   
> -	synchronize_rcu();
> -	put_pid(old);
> +	call_rcu(&old->rcu, drm_file_put_old_pid);
>   }
>   
>   /**
> 
> ---
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
> change-id: 20261215-feat-drm-file-pid-rcu-5595faf0aee1
> 
> Best regards,

