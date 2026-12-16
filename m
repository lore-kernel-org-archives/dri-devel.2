Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D0B606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LwBTxut2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF6F210E44E;
	Wed, 16 Dec 2026 02:41:27 +0000 (UTC)
Received: from mail-m158217.netease.com (mail-m158217.netease.com
 [47.251.158.217])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7594D10E44E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:41:21 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7114fa78a;
 Wed, 16 Dec 2026 10:41:17 +0800 (GMT+08:00)
Message-ID: <0be329f8-b7a3-4f67-ae94-af3343e85763@rock-chips.com>
Date: Wed, 16 Dec 2026 10:41:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/15] accel: rocket: Reset the NPU before detaching
To: MidG971 <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, tomeu@tomeuvizoso.net, heiko@sntech.de,
 ogabbay@kernel.org, joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-5-midgy971@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261215104332.1959585-5-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27cb9bef303a7kunm50190d8f8ccaf2
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHhkaVh1LSkhDSkNKTh1LSlYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
 b=LwBTxut20yKKNKw1NWNn6pZjGuRJFk5zU1tDRgvVRNqNoibMjXZjPbAGR/LZ44SDR85odirbuYLiylbGpjH5JNu/6AJ/xtgHOv27QxMh0wpo+bD0hjhO9PeTbCTcCPLRTe8YBjDZQqPpCtsAPoJyEpd4Wdb7Bp+NfDwZb931pJs=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=NXw8k0J2ewgWfWVWLsAX8cxHfgf5L/j2TAQr/JOo1N4=;
 h=date:mime-version:subject:message-id:from;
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

On 12/15/2026 6:43 PM, MidG971 wrote:
> From: Midgy BALON <midgy971@gmail.com>
> 
>  the IOMMU on timeout

Hmmm. Broken subject...

> 
> On a job timeout the NPU AXI master can be left wedged with
> outstanding transactions. rocket_reset() detached the IOMMU group
> before resetting the hardware, so iommu_detach_group() ->
> __iommu_group_set_core_domain() asked the rk_iommu to stall and wait
> for the in-flight transactions to drain. They never did, the stall
> request timed out (-ETIMEDOUT) and the IOMMU core WARNed:
> 
>   WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
>     iommu_detach_group
>     rocket_reset
>     rocket_job_timedout
> 
> Assert the core reset first: it quiesces the AXI master so the
> following IOMMU detach completes cleanly. Move the detach after
> rocket_core_reset() and out of the job_lock (it does not touch
> in_flight_job).
> 
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  drivers/accel/rocket/rocket_job.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
> index 454d465a3..10ed89725 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -424,14 +424,20 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
>  	scoped_guard(mutex, &core->job_lock) {
>  		put_job_ref = core->in_flight_job;
>  
> -		iommu_detach_group(NULL, core->iommu_group);
> -
>  		core->in_flight_job = NULL;
>  	}
>  
> -	/* Proceed with reset now. */
> +	/*
> +	 * Reset the NPU hardware before detaching the IOMMU. A timed-out job
> +	 * leaves the NPU AXI master wedged; detaching the IOMMU then issues a
> +	 * stall request that never drains and times out (warning in the IOMMU
> +	 * core). Asserting the core reset first quiesces the master so the
> +	 * detach completes cleanly.
> +	 */
>  	rocket_core_reset(core);
>  
> +	iommu_detach_group(NULL, core->iommu_group);
> +

This is correct, because the IOMMU may still be active, and it should
not be detached in this case. I think you could further shorten the 
comment here.

And if you do that, feel free to add:

Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>

>  	if (put_job_ref)
>  		pm_runtime_put_autosuspend(core->dev);
>  

-- 
Best, 
Chaoyi
