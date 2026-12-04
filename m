Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DBE606A32F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ubdmYopX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ABA2112EDB;
	Fri,  4 Dec 2026 11:09:59 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 7D0FF112EEF
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:09:53 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0B30614BF;
 Fri,  4 Dec 2026 03:09:50 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 72B573F632;
 Fri,  4 Dec 2026 03:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1796382592; bh=a+Uis4e0AyW6YX1ZD0kXHkddx5TaLyTLov6MkgPzpWM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=ubdmYopXNvl0qBfKBmV6NcQhNzGAiyW7sYeYIt5zjUfjQwR+tehxugeCG551o+8oC
 ZX570FccFocsbqorKTXTb+Mgh/fFm3qqgc0Bc4RodoaLeTW1oBDvKfuZXL5aXD0TGV
 MOUlfGssN1ZBZxOdtZZRe3W2LDtb5DepGJhlKpbc=
Message-ID: <a1df9f81-0e30-40e0-b9d3-f94a1bcd3416@arm.com>
Date: Fri, 4 Dec 2026 11:09:49 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/panfrost: fix stuck reset.pending on JOB_BUS_FAULT
To: pedro@performanc.org, dri-devel@lists.freedesktop.org
Cc: Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Adri=C3=A1n_Larumbe?=
 <adrian.larumbe@collabora.com>, linux-kernel@vger.kernel.org
References: <a3b7a3f3-4da6-4a41-b842-cf9778dd7ba1@performanc.org>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <a3b7a3f3-4da6-4a41-b842-cf9778dd7ba1@performanc.org>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 19/11/2026 19:10, ThePedroo wrote:
> From: Pedro Olímpio <pedro@performanc.org>
> 
> panfrost_job_handle_err() signals job->done_fence and then calls
> drm_sched_fault(), which just queues the scheduler timeout work.
> panfrost_job_timedout() bails with DRM_GPU_SCHED_STAT_NO_HANG when it
> sees the already-signaled fence:
> 
> 	if (dma_fence_is_signaled(job->done_fence))
> 		return DRM_GPU_SCHED_STAT_NO_HANG;
> 
> so the reset never runs and reset.pending stays stuck at 1. Every
> later job is then enqueued in pfdev->jobs but never started ian
> panfrost_job_hw_submit(), until it hits the 500ms timeout.
> 
> Queue the existing ordered reset work instead, which runs
> panfrost_reset() unconditionally (when pending is set), even though
> the fence was already signaled.
> 
> Fixes: 030761e097b4 ("drm/panfrost: Queue jobs on the hardware")
> Signed-off-by: Pedro Olímpio <pedro@performanc.org>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
>  drivers/gpu/drm/panfrost/panfrost_job.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_job.c b/drivers/gpu/drm/panfrost/panfrost_job.c
> index d59b4863b8ad..8c45ffec1107 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_job.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_job.c
> @@ -497,10 +497,8 @@ static void panfrost_job_handle_err(struct panfrost_device *pfdev,
>  
>  	pm_runtime_put_autosuspend(pfdev->base.dev);
>  
> -	if (panfrost_exception_needs_reset(pfdev, js_status)) {
> -		atomic_set(&pfdev->reset.pending, 1);
> -		drm_sched_fault(&pfdev->js->queue[js].sched);
> -	}
> +	if (panfrost_exception_needs_reset(pfdev, js_status))
> +		panfrost_device_schedule_reset(pfdev);
>  }
>  
>  static void panfrost_jm_handle_done(struct panfrost_device *pfdev,

