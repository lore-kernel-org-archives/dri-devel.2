Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADF4606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbNNsvsY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FC5F10E581;
	Wed, 30 Dec 2026 18:25:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACA7C10E581
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:25:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0B989605D0;
 Wed, 30 Dec 2026 18:25:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 603501F00934;
 Wed, 30 Dec 2026 18:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798655139;
 bh=4/vBsxkLzARu8n6M24zTcGIeDwtXrgPQvAjD0HJqBWo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=VbNNsvsYCxP5Cv9NYMCjoU9x+E7ZB6UJ8t91ZsSvzHrbWJDx7gu5gEZhkIShCkksy
 56xoZbWU9rp3z5egZZMFZFU3Zxjb6AniPlR4mrR8a852Y+t+9begwcRX72XyEznKiz
 MxjeSI9Rb8frYUHIHIxCpXBEvV5OUw0v5vo/n/WWfsmZrHsssVvJsf+j7qn2nS9K3J
 sVTwCwGryWjzHtzVqdShhn8CkGnQR+hj2vrgMpS+EwYf/EWD8vAUg9BJM6W6rXSABU
 MnBFLY84fwVZW9UGXv/ChXv6DhR7S91ZeiNQlWWGK+UnuZJ8uMr6ayt34JYLLlXiA3
 Qjnq2KbnSikTQ==
Date: Wed, 30 Dec 2026 12:25:38 -0600
From: Rob Herring <robh@kernel.org>
To: Xiang Wang <2502644103@qq.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] accel/ethosu: Hold a reference for the active perfmon
Message-ID: <20261230182538.GA2378766-robh@kernel.org>
References: <tencent_141A510BEACE81654A20ADC68D1E26DF9007@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_141A510BEACE81654A20ADC68D1E26DF9007@qq.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:02:56PM +0800, Xiang Wang wrote:
> ethosu_perfmon_start() stores the perfmon pointer in
> ethosu->perfmon_state.active without taking a reference, and jobs keep
> the perfmon active until the next job switches it in
> ethosu_switch_perfmon().
> 
> If userspace destroys a perfmon via DRM_IOCTL_ETHOSU_PERFMON_DESTROY
> while a job referencing it is still queued (before ethosu_job_run()
> activates it), ethosu_perfmon_delete() skips stopping it and drops the
> xarray reference, leaving only job->perfmon holding the last reference.
> When the job runs, ethosu_perfmon_start() sets perfmon_state.active
> without incrementing refcnt; when the job subsequently finishes,
> ethosu_job_err_cleanup() drops the final reference and frees the
> perfmon while perfmon_state.active still points to it. The next
> ethosu_switch_perfmon() call then reads and writes freed memory in
> ethosu_perfmon_stop_locked().
> 
> Fix this by taking a reference in ethosu_perfmon_start() (under
> perfmon_state.lock) and dropping it in ethosu_perfmon_stop_locked()
> whenever perfmon_state.active is cleared. Also check
> pm_runtime_get_if_active() <= 0 rather than !pm_runtime_get_if_active()
> so that both suspended (0) and runtime-PM-disabled (-EINVAL) states drop
> the active reference without touching PMU registers or calling an
> unbalanced pm_runtime_put(). Finally, stop any remaining active perfmon
> via ethosu_perfmon_fini() in ethosu_remove() after ethosu_job_fini() has
> stopped the scheduler, so an orphaned active perfmon cannot leak on
> device removal.
> 
> Fixes: 17cdb54644e7 ("accel: ethosu: Add performance counter support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiang Wang <2502644103@qq.com>
> ---
> Testing notes:
> - Build-tested only on arm64 (W=1, zero warnings); no Ethos-U hardware
>   available locally.
> - Verified the reference-counting lifecycle and concurrent destroy/switch/
>   remove paths with a host-side ASan/UBSan model reproducing the UAF on
>   the unpatched code and confirming zero UAF/leaks with this fix.
> - Keeps the existing lazy-switch behavior intact and is scoped strictly
>   to active perfmon reference ownership (general DRM unplug hardening
>   and the separate get_values() copy_to_user locking race are left out
>   of this patch).
> 
>  drivers/accel/ethosu/ethosu_drv.c     |  1 +
>  drivers/accel/ethosu/ethosu_drv.h     |  1 +
>  drivers/accel/ethosu/ethosu_perfmon.c | 16 +++++++++++++++-
>  3 files changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
> index 4a24bbd..a156dfb 100644
> --- a/drivers/accel/ethosu/ethosu_drv.c
> +++ b/drivers/accel/ethosu/ethosu_drv.c
> @@ -389,6 +389,7 @@ static void ethosu_remove(struct platform_device *pdev)
>  
>  	drm_dev_unregister(&ethosudev->base);
>  	ethosu_job_fini(ethosudev);
> +	ethosu_perfmon_fini(ethosudev);

I think this has to be done after the FD is closed. See the prior patch 
posted for this issue.

>  	if (ethosudev->sram)
>  		gen_pool_free(ethosudev->srampool, (unsigned long)ethosudev->sram,
>  			      ethosudev->npu_info.sram_size);
> diff --git a/drivers/accel/ethosu/ethosu_drv.h b/drivers/accel/ethosu/ethosu_drv.h
> index 2193bc5..b5f8211 100644
> --- a/drivers/accel/ethosu/ethosu_drv.h
> +++ b/drivers/accel/ethosu/ethosu_drv.h
> @@ -58,6 +58,7 @@ void ethosu_perfmon_stop(struct ethosu_device *ethosu,
>  			 struct ethosu_perfmon *perfmon, bool capture);
>  void ethosu_perfmon_stop_locked(struct ethosu_device *ethosu, struct ethosu_perfmon *perfmon,
>  				bool capture);
> +void ethosu_perfmon_fini(struct ethosu_device *ethosu);
>  struct ethosu_perfmon *ethosu_perfmon_find(struct ethosu_file_priv *ethosu_priv,
>  					   int id);
>  void ethosu_perfmon_open_file(struct ethosu_file_priv *ethosu_priv);
> diff --git a/drivers/accel/ethosu/ethosu_perfmon.c b/drivers/accel/ethosu/ethosu_perfmon.c
> index 26f6253..e43709a 100644
> --- a/drivers/accel/ethosu/ethosu_perfmon.c
> +++ b/drivers/accel/ethosu/ethosu_perfmon.c
> @@ -54,6 +54,7 @@ void ethosu_perfmon_start(struct ethosu_device *ethosu, struct ethosu_perfmon *p
>  	writel_relaxed(mask, ethosu->pmu_regs + NPU_REG_PMCNTENSET);
>  	writel_relaxed(PMCR_CNT_EN | PMCR_EVENT_CNT_RST | PMCR_CYCLE_CNT_RST,
>  		ethosu->pmu_regs + NPU_REG_PMCR);
> +	ethosu_perfmon_get(perfmon);
>  	ethosu->perfmon_state.active = perfmon;
>  }
>  
> @@ -71,8 +72,14 @@ void ethosu_perfmon_stop_locked(struct ethosu_device *ethosu, struct ethosu_perf
>  
>  	ncounters = perfmon->ncounters - 1;
>  
> -	if (!pm_runtime_get_if_active(ethosu->base.dev)) {
> +	/*
> +	 * pm_runtime_get_if_active() returns 0 when suspended and -EINVAL
> +	 * when runtime PM is disabled; no usage count is acquired in either
> +	 * case.
> +	 */
> +	if (pm_runtime_get_if_active(ethosu->base.dev) <= 0) {

This is  a separate issue for which a patch was already posted. Please 
see:

https://lore.kernel.org/all/20261029-ethosu-fixes-v4-6-4aa25e22578e@kernel.org

Rob
