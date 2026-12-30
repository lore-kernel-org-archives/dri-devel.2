Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289F7606A695
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T46oRHDK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82B8210E69C;
	Wed, 30 Dec 2026 10:25:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC79910E69C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:25:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A5ADA42A19;
 Wed, 30 Dec 2026 10:25:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D8101F000DA;
 Wed, 30 Dec 2026 10:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798626331;
 bh=5khfb1Rf9uuEWTc5nLYg7dPeKC6FD9WQMZxqriBbriQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=T46oRHDKjcbPzlTW0ISAZhKV8CCNeno32tzP3nHFDO1hI6fbrrokMHl/h4EIiMlCB
 raEm2VSsI8ccnAo4+wk2Nl0JfqBk3QdHTsijGSn3DGWP3zh9YaRVHROMNM6ceSZ+3N
 TQPWPJK9Y8//53BF7NRm1hKgkq3lE/k6JCVOxwSuLKmYn20qXFCSyJyRHWHl4SlBFi
 Ic1/vMZ3aU+BvzEKl06d+Hcj06I4sF8tqPtRn+jGWbI3Y1IcaJhTZ7mleC26CXjKND
 g84MlpGF9D+U2GHW9mfGIUwJOf6PrpKSZiSbzfm/VyowJ5LAJ5TDvqg8a35iElIHR2
 7/gPJ2hXRju+w==
Message-ID: <sashiko-outbox-292689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm: Honor the caller's time namespace for absolute
 timeouts
To: "Zhenghong Liu" <2393963330@qq.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <tencent_05D26A6B6EA666C612E56CD92A024ABCFD05@qq.com>
References: <tencent_05D26A6B6EA666C612E56CD92A024ABCFD05@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:25:31 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm: to_ktime() overflows large deadlines under negative
  timens offset
--

commit 07c463bd0008eb338826350f626cd4cbb9d75b21
Author: Zhenghong Liu <2393963330@qq.com>

drm/msm: Honor the caller's time namespace for absolute timeouts

This patch converts absolute CLOCK_MONOTONIC deadlines in to_ktime() to host
time with timens_ktime_to_host() for MSM_WAIT_FENCE and MSM_GEM_CPU_PREP.

> diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
> index 42cf102e9fd5b..1f0db9ac2b730 100644
> --- a/drivers/gpu/drm/msm/msm_drv.c
> +++ b/drivers/gpu/drm/msm/msm_drv.c

[ ... ]

> @@ -468,7 +469,9 @@ static int msm_ioctl_gem_new(struct drm_device *dev, =
void *data,
> =20
>  static inline ktime_t to_ktime(struct drm_msm_timespec timeout)
>  {
> -	return ktime_set(timeout.tv_sec, timeout.tv_nsec);
> +	ktime_t deadline =3D ktime_set(timeout.tv_sec, timeout.tv_nsec);
> +
> +	return timens_ktime_to_host(CLOCK_MONOTONIC, deadline);
>  }
> =20
>  static int msm_ioctl_gem_cpu_prep(struct drm_device *dev, void *data,

[Severity: Medium]
Can this wrap deadline to a negative ktime_t when the caller is in a time
namespace with a negative CLOCK_MONOTONIC offset?

When userspace passes a large or effectively infinite timeout (tv_sec >=3D
KTIME_SEC_MAX), ktime_set() clamps deadline to KTIME_MAX.  With a negative
offset, do_timens_ktime_to_host() subtracts that offset from KTIME_MAX:

kernel/time/namespace.c:do_timens_ktime_to_host() {
    ...
	} else {
		tim =3D ktime_sub(tim, offset);
		if (unlikely(tim > KTIME_MAX))
			tim =3D KTIME_MAX;
	}
    ...
}

Because ktime_t is a signed s64 and KTIME_MAX is S64_MAX, ktime_sub() wraps
negative and the tim > KTIME_MAX check never triggers.  timeout_to_jiffies()
then returns 0, so MSM_WAIT_FENCE fails immediately with -ETIMEDOUT instead
of waiting (and MSM_GEM_CPU_PREP with -EBUSY).

Clamping to KTIME_MAX before subtracting when offset < 0 and
tim > KTIME_MAX + offset in do_timens_ktime_to_host() would fix this for
drm/msm and other callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_05D26A6B6EA=
666C612E56CD92A024ABCFD05@qq.com?part=3D1
