Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3902B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuO8PLgw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5055D10E9D2;
	Thu, 10 Dec 2026 00:39:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E89A10E9D2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:39:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C2E4542A5F;
 Thu, 10 Dec 2026 00:39:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88E7C1F00936;
 Thu, 10 Dec 2026 00:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796863171;
 bh=904CjUMlvRr7BSpsq4Ap3NDIL2mvmHJlbsXTOjhXGzI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WuO8PLgwPYQ1KVQY7CCvPL6VHJC+0Aa/jnWoR3U7qstXoqE5RZOn1K0IEu/DF21nu
 RL4F0Pi6s5Lu/UZ4ZmaY4uGoUZZ1ndmKL3JgYWEQs+Xv9KiBNXNUNhUeF+mDHvWBDM
 KMfaezzak47oiykZeR9SkdV+m4yUSUrHLGA40lU54aDVxjwO/o6kp+IiGsaN2WVpTF
 ma++R29a4xd0GIus8i8XF+YObXI2/c8v8L5eAqzO+M+R7MkA5ksKVT9lGHe6YH7kXN
 GutqhTvB2H8e6iSBYZuNDC2RfgnmGRKJIp6snDg4/G8kCg2WwN/WYjDC/QysWqEfWj
 88tOI2LRtirKg==
Message-ID: <sashiko-outbox-259935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dma-buf/sync_file: don't truncate the size of the
 fence info array
To: "Sanghyun Park" <z2ad0nam@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261210002201.1967-1-z2ad0nam@gmail.com>
References: <20261210002201.1967-1-z2ad0nam@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:39:31 +0000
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
- [Medium] dma-buf/sync_file: size-query path truncates or saturates
  info.num_fences
--

commit 8b86211031c71075458dba52b2278a93cdf4efda
Author: Sanghyun Park <z2ad0nam@gmail.com>

dma-buf/sync_file: don't truncate the size of the fence info array

This commit changes sync_file_ioctl_fence_info() to track num_fences in a
size_t using size_add(), reject counts exceeding KMALLOC_MAX_SIZE, allocate
fence_info with kcalloc(), and copy only the entries filled by the second
loop.

> diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
> index 2166bbdf7e4a4..b84cc417fb3fc 100644
> --- a/drivers/dma-buf/sync_file.c
> +++ b/drivers/dma-buf/sync_file.c
> @@ -298,10 +298,9 @@ static long sync_file_ioctl_fence_info(struct sync_f=
ile *sync_file,
>  	struct sync_fence_info *fence_info =3D NULL;
>  	struct dma_fence_unwrap iter;
>  	struct sync_file_info info;
> -	unsigned int num_fences;
>  	struct dma_fence *fence;
> +	size_t num_fences;
>  	int ret;
> -	__u32 size;
> =20
>  	if (copy_from_user(&info, (void __user *)arg, sizeof(info)))
>  		return -EFAULT;
> @@ -309,9 +308,14 @@ static long sync_file_ioctl_fence_info(struct sync_f=
ile *sync_file,
>  	if (info.flags || info.pad)
>  		return -EINVAL;
> =20
> +	/*
> +	 * The entries of a fence array are returned again for every chain
> +	 * link which uses it, so this count is not limited by the number of
> +	 * fences which exist. Saturate instead of wrapping around.
> +	 */
>  	num_fences =3D 0;
>  	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
> -		++num_fences;
> +		num_fences =3D size_add(num_fences, 1);
> =20
>  	/*
>  	 * Passing num_fences =3D 0 means that userspace doesn't want to

[Severity: Medium]
Does the info.num_fences =3D=3D 0 query path still silently truncate or
saturate info.num_fences when the unwrapped count exceeds U32_MAX?

When userspace queries the fence count with info.num_fences =3D=3D 0,
sync_file_ioctl_fence_info() jumps directly to no_fences:, bypassing the
KMALLOC_MAX_SIZE check, and assigns size_t num_fences to the __u32
info.num_fences before returning 0.

With a dma_fence_chain repeating a dma_fence_array more than U32_MAX
times, 64-bit kernels silently truncate info.num_fences modulo 2^32 (for
example reporting 0 for 2^32 fences), while 32-bit kernels silently report
a saturated U32_MAX and still return 0.

Should the counting loop return an error such as -EOVERFLOW once the count
exceeds U32_MAX?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210002201.1967=
-1-z2ad0nam@gmail.com?part=3D1
