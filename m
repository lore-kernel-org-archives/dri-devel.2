Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51030606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZqupGra
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F76210EFDF;
	Tue, 22 Dec 2026 12:42:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47E7C10EFDF
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:41:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DDD9D43474;
 Tue, 22 Dec 2026 12:41:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9271F000DA;
 Tue, 22 Dec 2026 12:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797943316;
 bh=T7ynS+lXfix/46GheJM1h9BpuxhQpA4LusDclaf5KVc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HZqupGraht1p2HNCouVwV2Jrt1ZiVD7aNXJC0EHbbrosYLMJPBd19XppgV0Apg0qH
 p2GTSVHDrzFpfNoPM+3PVVBJjp9fIx9di9pumqhjsna0OOAekJJC23vS4ZGHzcuhiC
 vwpuQiNpe5K8jx0cICz1+a9TL093cKqd+Kkgudt4wXmjU7xsjdhwlNFR0QrE/Ue70J
 n45f55ybMvd9vwpivkQMKxC0lW9P+64qyE5XCQYb2O3hQeG8psU4AmRTcS2UenNY1q
 LSAozrLRznueuGndly7WzkzByIoTq8ADdR4NAWU+xVy1MDYoqV8ZbA7HMRB//JblbI
 E/m7wyJkwEuCg==
Message-ID: <sashiko-outbox-284281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 06/09] accel: rocket: Count the RK3568 command
 stream in single entries
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222123341.89205-7-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
 <20261222123341.89205-7-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:41:56 +0000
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
- [Medium] accel/rocket: mis-split scale breaks RK3588 bisect and
  contradicts commit log
--

commit 4e9825bb26763239c6a9f56ca606269db75529a3
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Count the RK3568 command stream in single entries

This commit sets pc_data_amount_scale to 2 in rk3588_soc_data.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index 1c569ed864341..02aafe3c4846c 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -293,6 +293,7 @@ static const struct rocket_soc_data rk3568_soc_data =
=3D {
>  static const struct rocket_soc_data rk3588_soc_data =3D {
>  	.num_cores =3D 3,
>  	.dma_bits =3D 40,
> +	.pc_data_amount_scale =3D 2,
>  };
> =20
>  static const struct of_device_id dt_match[] =3D {

[Severity: Medium]
Was the pc_data_amount_scale change mis-split between commit "accel: rocket:
Add RK3568 SoC support" and this commit?

The commit message describes introducing pc_data_amount_scale and updating
the command stream count and regcmd_count check, but this diff only sets
.pc_data_amount_scale =3D 2 on rk3588_soc_data.  The rest of the change was
already committed in commit "accel: rocket: Add RK3568 SoC support".

Because rk3588_soc_data.pc_data_amount_scale is left implicitly 0 across the
three intermediate commits, rocket_copy_tasks() evaluates
ROCKET_MAX_REGCMDS(0) to 0 and rejects every RK3588 task with -EINVAL,
breaking git bisect on RK3588.

Consider introducing pc_data_amount_scale with .pc_data_amount_scale =3D 2 =
for
RK3588 and the rocket_job.c updates before commit "accel: rocket: Add RK3568
SoC support", or folding this line into that commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123341.8920=
5-1-midgy971@gmail.com?part=3D6
