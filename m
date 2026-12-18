Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F371606A683
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JBzN5rom
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC44E1138BC;
	Fri, 18 Dec 2026 16:44:45 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id F33C31138BA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:44:21 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C07D21476;
 Fri, 18 Dec 2026 08:44:18 -0800 (PST)
Received: from [10.0.128.178] (e122027.cambridge.arm.com [10.0.128.178])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2D8013F86F;
 Fri, 18 Dec 2026 08:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797612261; bh=1XSglhHen6BWFZLJ/XWo7sxVtcYFQ4OC6Ny5yjBCg/I=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=JBzN5rom4K/qB9stnRORJ7Q9SbivN4u6qKOtpRDvl1vsEtAEs2AsAhkVljohY59P/
 AWYJrCTI+Mrwq7+Js8B2SKByaBrL7JTFjBf3mnPbhKUo9oefr1zyQo/sUx4S6U0Jfi
 VcOxr53mrX0vkZ8xqH0jF0s7VGLqgcfdWv4zDPsg=
Message-ID: <89956de2-73e3-4aa3-8957-bb39e128f32e@arm.com>
Date: Fri, 18 Dec 2026 16:44:17 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/panthor: Let devfreq report the OPP frequency
To: Weihong Guan <weihong.guan@gmail.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Liviu Dudau <liviu.dudau@arm.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Karunika Choo <karunika.choo@arm.com>, Akash Goel <akash.goel@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261216022125.2109695-1-weihong.guan@gmail.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261216022125.2109695-1-weihong.guan@gmail.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 02:21, Weihong Guan wrote:
> Since commit 3dd4844ba04b ("drm/panthor: call into devfreq for current
> frequency"), panthor_devfreq_get_cur_freq() reports clk_get_rate() to
> devfreq. Before it, panthor had no get_cur_freq() and devfreq kept the
> OPP frequency it had set. The clock does not always run at the OPP's
> exact rate: on RK3588 six of the eight GPU OPPs miss it (400, 600, 700,
> 800, 900 and 1000 MHz run at 396, 594, 594, 786.43, 850 and 850 MHz).
> 
> Each time the GPU is runtime-resumed, devfreq_monitor_resume() takes
> that rate as previous_freq. The next devfreq_update_status() can't find
> it in the frequency table, so the transition and the time spent since
> are lost from trans_stat, and the log fills with
> 
>   devfreq fb000000.gpu: Couldn't update frequency transition information.
> 
> (237 times in one desktop boot).
> 
> Drop get_cur_freq() again. Without it, devfreq reports previous_freq,
> the OPP frequency it last set, in sysfs cur_freq and its statistics.
> panthor_devfreq_get_freq() now reads the core clock itself, so fdinfo's
> drm-curfreq keeps showing the rate the GPU runs at, also when something
> other than panthor changes it, which is what the commit above was for.
> 
> Fixes: 3dd4844ba04b ("drm/panthor: call into devfreq for current frequency")
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>

Reviewed-by: Steven Price <steven.price@arm.com>

Thanks,
Steve

> ---
> 
> v2:
> - Drop get_cur_freq() and let devfreq report its previous_freq, instead
>   of caching the OPP frequency in panthor (Sashiko's review of v1:
>   devfreq already keeps it). No new field; 23 lines out, one in.
>   https://lore.kernel.org/all/sashiko-outbox-270099@kernel.org/
> - Subject was "Report the OPP frequency to devfreq".
> - v1: https://lore.kernel.org/all/20261215065505.2002257-1-weihong.guan@gmail.com/
> 
> Based on drm-misc-next 49f94d85d7, where it is build-tested only. On
> 7.4-rc6, which is what ran on hardware, panthor_devfreq_get_freq() has
> no devfreq-disabled branch, so there it keeps returning 0 without
> devfreq and reads the clock otherwise; the rest is the same.
> 
> Tested on an RK3588 laptop (YourLand CodeBook), 7.4-rc6 plus its board
> patches and this one, simple_ondemand and the userspace governor:
> 
>   "Couldn't update frequency transition information"  0
>       (boot, glmark2, idle, pinning; 237 in one desktop boot without)
>   sysfs cur_freq under glmark2               1000000000
>   fdinfo drm-curfreq under glmark2           850000000 Hz
>   trans_stat                                 8 transitions across load
>                                              and idle (runtime suspend
>                                              and resume between)
>   each of the 8 OPPs pinned                  cur_freq = the OPP
> 
> Not run: the devfreq_disabled path; there is no devfreq device then, and
> drm-curfreq reads the clock as before.
> 
> Left alone on purpose: get_dev_status() still gives the clock rate to
> the governor and to devfreq_cooling, whose power lookups want an exact
> OPP (get_perf_idx(), get_voltage()); with the power allocator they miss
> at the six OPPs above. That is the same before and after this patch and
> would be a follow-up. The 900 MHz and 1 GHz OPPs running at 850 MHz is
> a separate clock question; drm-curfreq keeps showing it.
> 
> Build-tested: drm-misc-next on x86_64 (COMPILE_TEST, panthor =m, W=1,
> no warnings); arm64 on 7.4-rc6.
> 
> Claude Code (Claude Opus 5.5) helped me find the bug, wrote the code
> change (the removal Sashiko suggested) and drafted the text, and ran the
> tests with me; I checked the code against the devfreq core and the
> measurements on the board.
> 
>  drivers/gpu/drm/panthor/panthor_devfreq.c | 24 +----------------------
>  1 file changed, 1 insertion(+), 23 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
> index 8b215e24b0..9a8e399ee3 100644
> --- a/drivers/gpu/drm/panthor/panthor_devfreq.c
> +++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
> @@ -114,21 +114,11 @@ static int panthor_devfreq_get_dev_status(struct device *dev,
>  	return 0;
>  }
>  
> -static int panthor_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
> -{
> -	struct panthor_device *ptdev = dev_get_drvdata(dev);
> -
> -	*freq = clk_get_rate(ptdev->clks.core);
> -
> -	return 0;
> -}
> -
>  static struct devfreq_dev_profile panthor_devfreq_profile = {
>  	.timer = DEVFREQ_TIMER_DELAYED,
>  	.polling_ms = 50, /* ~3 frames */
>  	.target = panthor_devfreq_target,
>  	.get_dev_status = panthor_devfreq_get_dev_status,
> -	.get_cur_freq = panthor_devfreq_get_cur_freq,
>  };
>  
>  int panthor_devfreq_init(struct panthor_device *ptdev)
> @@ -323,17 +313,5 @@ void panthor_devfreq_record_idle(struct panthor_device *ptdev)
>  
>  unsigned long panthor_devfreq_get_freq(struct panthor_device *ptdev)
>  {
> -	struct panthor_devfreq *pdevfreq = ptdev->devfreq;
> -	unsigned long freq = 0;
> -	int ret;
> -
> -	if (!pdevfreq->devfreq)
> -		ret = panthor_devfreq_get_cur_freq(ptdev->base.dev, &freq);
> -	else
> -		ret = pdevfreq->devfreq->profile->get_cur_freq(ptdev->base.dev, &freq);
> -
> -	if (ret)
> -		return 0;
> -
> -	return freq;
> +	return clk_get_rate(ptdev->clks.core);
>  }

