Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DE1606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MX3JXmpo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 298F910E3F8;
	Tue, 15 Dec 2026 10:52:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12C1510E3F8
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:52:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DEB3440D76;
 Tue, 15 Dec 2026 10:52:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B551F00936;
 Tue, 15 Dec 2026 10:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797331967;
 bh=l2mizl9eKWPAVHu9IP1uI8V6nAvESkZSj6WCmiJhnAM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MX3JXmpo/9ieru3q0eiVJrBCqvbO84r/Q519HGkdg+J5WRe2s3Wu4y7qOX2rDvOqh
 yCQ0dAiBZa4TxInCSMB4NRB8h7rIV7p5POA0U8Wm7P24z8XhJ98JuYLpUsFr07H4sc
 ozv/zhttd6thLyIRia8/Mo+iuQgesW7JYk06j6JWj43dBszvuswym1dQW7toJwoJ7C
 BUZHANQwxih0SPznrbhDzHU07qbdDaLTccLyOfiiisLI3cOm3AHcG6p/tldyGWR7ud
 ni37A9QBTzNyHdz2MySDyNvyosbyqtDWm9Nju9hP5PCwV2ti0NI+YyJZJNsTcjLcrt
 ISg9sOQmXVmbw==
Message-ID: <sashiko-outbox-270428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/15] accel: rocket: Count the RK3568 command stream in
 single entries
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-10-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-10-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:52:47 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] accel/rocket: Co-developed-by trailer missing matching
  Signed-off-by
- [Medium] accel/rocket: hardcoded ROCKET_MAX_REGCMDS truncates RK3568
  register count
- [Low] accel/rocket: missing kernel-doc for pc_data_amount_scale in
  rocket_soc_data
--

commit fd35a92c4f8106d97e60fbbef04c3c962df7c863
Author: Midgy BALON <midgy971@gmail.com>

> accel: rocket: Count the RK3568 command stream in single entries
>
> PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
> fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
> commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
> the vendor driver has pc_data_amount_scale =3D 1 for rk356x and 2 for
> every other SoC.
>
> With the pair count the PC on RK3568 fetches only the first half of a
> task. A convolution then never reaches its CMAC, DPU and RDMA setup or
> the final op_en, so the CNA never fetches weights and the job times
> out.
>
> Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
> which keeps the existing SoCs unchanged.
>
> Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
> the single-entry count a convolution completes with output matching
> the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
> with the pair count it times out with no weight read.
>
> Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
> Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: High]
The Co-developed-by: trailer for Jiaxing Hu is missing a matching
Signed-off-by: trailer.  Per Documentation/process/submitting-patches.rst,
every Co-developed-by: must be immediately followed by the co-author's
Signed-off-by:, or dropped if no sign-off applies.

> diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/ro=
cket_core.h
> index 5a600bec2a64c..f3062ae0af080 100644
> --- a/drivers/accel/rocket/rocket_core.h
> +++ b/drivers/accel/rocket/rocket_core.h
> @@ -25,6 +25,11 @@ struct rocket_soc_data {
>  	unsigned int num_cores;
>  	unsigned int dma_bits;
>  	int (*noc_init)(struct rocket_core *core);
> +	/*
> +	 * PC_DATA_AMOUNT counts the command stream in units of this many
> +	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
> +	 */
> +	unsigned int pc_data_amount_scale;
>  };

[Severity: Low]
struct rocket_soc_data has a kernel-doc comment, so adding
pc_data_amount_scale without a @pc_data_amount_scale entry triggers a
W=3D1 / scripts/kernel-doc warning.  Could this comment be moved into the
struct's kernel-doc block?

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index ccd46ad59bb91..8c4d048806b01 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
[ ... ]
> @@ -161,8 +161,10 @@ static void rocket_job_hw_submit(struct rocket_core =
*core, struct rocket_job *jo
>  					    extra_bit);
> =20
>  	rocket_pc_writel(core, BASE_ADDRESS, task->regcmd);
> +	scale =3D core->soc_data->pc_data_amount_scale;
>  	rocket_pc_writel(core, REGISTER_AMOUNTS,
> -			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + 1) / 2 - 1)=
);
> +			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + scale - 1) /
> +							    scale - 1));

[Severity: Medium]
Can task->regcmd_count overflow the 16-bit PC_DATA_AMOUNT field on RK3568?

rocket_copy_tasks() validates task.regcmd_count against ROCKET_MAX_REGCMDS,
which is hardcoded for scale 2 (131072).  On RK3568, where
pc_data_amount_scale is 1, a task with regcmd_count in [65537, 131072]
passes validation and has bit 16 silently masked off by 0x0000ffff.

The PC then fetches the wrong number of commands (for example, 65537 wraps
to 0, fetching only 1 command) and the job times out.  Should
rocket_copy_tasks() bound regcmd_count using pc_data_amount_scale instead
and update the comment above ROCKET_MAX_REGCMDS?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D9
