Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5837B606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0IcfCqu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B524210E7B9;
	Wed,  9 Dec 2026 17:43:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85CA710E7B9
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 17:43:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 27E9743BFB;
 Wed,  9 Dec 2026 17:43:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDBEE1F0092B;
 Wed,  9 Dec 2026 17:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796838192;
 bh=ryK7E2HZauwqWHW3cOGvSUN3LJvTE+74VIrTJy7TH04=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b0IcfCqupKvEJqthy05d+VkDEni1Mh7VHW3wPbZJI9NBDWbAjUbuducyhIL0dQlaI
 IXfRaH0EB21RuvTL0KKRusjXIwwQ8NDMMxcd6mvkxnJOEjJ132XT8IeyKFFnQk5AEr
 2IkxvSH7AGzDwANafpjDtucIxUBgXwcg5dCjXXO263bxOT/vsS6fqSRBdeja5WUE6m
 536ErTwAKowShrYnoQ1rZ/DZPfaqbKmDrgkorSF9DPaP1QiMJ+KuxINuMVdvmUQdaB
 iNFrZaf6CvxvENK30xfmytg63IPVvL5TsY2ckqVAncwoy2NotX6Bu1JzfqjZSKIHkT
 J5ZYujD2W78kA==
Message-ID: <sashiko-outbox-259310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] accel/ivpu: Require CAP_PERFMON to start the metric
 streamer
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-ivpu-ms-rfc-v1-1-090dc16b4d01@gmail.com>
References: <20261209-ivpu-ms-rfc-v1-1-090dc16b4d01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:43:11 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/ivpu: ivpu_ms_start_ioctl() bypasses perf_allow_cpu()
--

commit 474c01ac5d1aaf0cc2928f9049bc94e249e2f867
Author: Suyuan Wang <stevewong@hust.edu.cn>

accel/ivpu: Require CAP_PERFMON to start the metric streamer

This patch adds a perfmon_capable() check to ivpu_ms_start_ioctl() so that
starting the NPU metric streamer returns -EACCES unless the caller has
CAP_PERFMON or CAP_SYS_ADMIN.

Link: https://www.intel.com/content/www/us/en/docs/vtune-profiler/user-guid=
e/2026-0/npu-exploration-analysis.html [1]

> diff --git a/drivers/accel/ivpu/ivpu_ms.c b/drivers/accel/ivpu/ivpu_ms.c
> index 489ab51d33410..2d19b089792a4 100644
> --- a/drivers/accel/ivpu/ivpu_ms.c
> +++ b/drivers/accel/ivpu/ivpu_ms.c

[ ... ]

> @@ -46,6 +47,9 @@ int ivpu_ms_start_ioctl(struct drm_device *dev, void *d=
ata, struct drm_file *fil
>  	    args->sampling_period_ns < MS_MIN_SAMPLE_PERIOD_NS)
>  		return -EINVAL;
> =20
> +	if (!perfmon_capable())
> +		return -EACCES;

[Severity: Medium]
Should ivpu_ms_start_ioctl() call perf_allow_cpu() instead of open-coding
perfmon_capable()?

An unconditional perfmon_capable() check breaks existing unprivileged NPU
profiling with no admin opt-out, rejecting callers even when
kernel.perf_event_paranoid is 0 or lower.

It also skips security_perf_event_open(PERF_SECURITY_CPU), so callers with
CAP_PERFMON or CAP_SYS_ADMIN bypass SELinux perf_event:cpu enforcement.

Calling perf_allow_cpu() enforces perfmon_capable() by default, honors
kernel.perf_event_paranoid <=3D 0, invokes the LSM hook, and falls back to
perfmon_capable() without CONFIG_PERF_EVENTS.

For an independent per-driver opt-out, xe_observation_paranoid_check() from
6680bf0cb726 ("drm/xe: gate observation streams with perf_allow_cpu()") also
pairs perf_allow_cpu() with a driver paranoid sysctl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-ivpu-ms-rf=
c-v1-1-090dc16b4d01@gmail.com?part=3D1
