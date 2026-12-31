Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF4A606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 13:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2l+TDMi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C87010E145;
	Thu, 31 Dec 2026 13:07:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CF2410E145
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 13:07:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E77BD4466F;
 Thu, 31 Dec 2026 13:07:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12E6C1F008B3;
 Thu, 31 Dec 2026 13:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798722456;
 bh=RcEsiBPcmGFNwpNZMq6xwHInmhMbcFMYj7WJzT8JNQw=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=I2l+TDMidFqD5yXqQFlLqchqIFZXh+yCDxUHOA8rYCc5Fq0ppPB/uA6zMAE/PBfGO
 Q6kGtsVRv3CFacAb0PwDtgzv3Sa10UrXxbf10nqEGqqzo7mzqpWVIBEWLA7OBxa26X
 q/Lk6aKCbuX6U5J0j71WH9t5BuVZZm8/F+5kLUL/mWXAwldy0LJamnrieHIWy4OCz0
 hNG9LaLWh6WzXomSGLKdbS73UN1nhGP0lKvfH7aki5frDzJOak0YYA4YvKt9NM6NKJ
 KLdNGOBQ6BnGWHsgAZKG668GpbzXPdnt5n3oMOJ2m/FMNTLOpAWzwRaLjFpGnVpPN0
 3i8xbW5tU65pQ==
Date: Thu, 31 Dec 2026 07:07:31 -0600
From: Rob Herring <robh@kernel.org>
To: Hao Liu <15515732093@163.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 2/2] accel/ethosu: cap the number of jobs in a submit ioctl
Message-ID: <20261231130731.GA134969-robh@kernel.org>
References: <6d55d8bf-d528-49c1-b357-2be9b204b528@163.com>
 <419db16a-a0ab-40b0-a482-8ae0a850b2b6@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <419db16a-a0ab-40b0-a482-8ae0a850b2b6@163.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 03:15:00AM +0000, Hao Liu wrote:
> ethosu_ioctl_submit() takes a user-controlled job_count and uses it,
> unbounded, to size a kvmalloc_objs() allocation, a copy_from_user()
> of job_count * sizeof(*jobs), and the loop that creates and submits
> one job per entry. kvmalloc() requests above INT_MAX bytes trigger
> the allocator's WARN, so a local user with access to the accel
> device can splat the kernel log at will (e.g. job_count =3D
> 0xffffffff); below that, a merely huge count still forces a
> multi-hundred-MB allocation and copy before any job is validated.
> 
> Cap job_count at 1M, the same bound drm/syncobj applies to its user
> handle arrays. That keeps the copied array at 40 MB worst case and
> far above any real submission batch -- jobs run sequentially on one
> NPU, so batches anywhere near the cap are not useful. Counts above
> the cap are rejected with -EINVAL before any allocation.
> 
> Signed-off-by: Hao Liu <15515732093@163.com>
> 
> ---
>  drivers/accel/ethosu/ethosu_job.c | 11 +++++++++++
>  1 file changed, 11 insertions(+), 0 deletions(-)
> 
> diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_=
> job.c
> index d656b3e..d46ab6b 100644
> --- a/drivers/accel/ethosu/ethosu_job.c
> +++ b/drivers/accel/ethosu/ethosu_job.c
> @@ -8,6 +8,7 @@
>  #include <linux/iopoll.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/sizes.h>
> =20

Your patch looks corrupted and doesn't apply.

Also, this doesn't need to be a series as the 2 patches aren't really 
related.

Rob
