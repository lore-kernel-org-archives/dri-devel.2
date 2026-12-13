Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AA9606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 09:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow5n6zGY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D837E10E355;
	Sun, 13 Dec 2026 09:29:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF06510E355
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 09:29:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DE74A6123B;
 Sun, 13 Dec 2026 09:29:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 494AD1F01562;
 Sun, 13 Dec 2026 09:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797154153;
 bh=h2bFUt0utEP/jfE1Ua5HT1uTGMdQoViZw2EI16NedMY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ow5n6zGYYZxfC0gIEag7ZFphVd+VQ15GTYqHiQX4B1Oz5usLXJMUYNtudOvToPJ2l
 Rhs3sGit9DV84K3e2fhV2wEDr4qp0Mj8cdaKfsWh6Rly4lcG6G/O5kR0zV1CRaAzcp
 /mcG4tyaVqKyo+z1M8Kqx6usNE4Deg7VrDyBQeV1b7Dt+PeTKUyGP0pgFhecVQ/vXk
 TkvDkO1H1SKjUuvAxDB4KXdD8PixinifOUak61P2sEDhlgaMx8StsG0XskoGRRh+VG
 I3Ct+wQsDWxxBS46mCw8L47iyJnon8F29uoVM5+e+Pnkf7khINlNZB61Plqj06qxgH
 KH6BIHR3admqw==
Message-ID: <sashiko-outbox-266559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] pmdomain: mediatek: mtk-mfg: Add MT6983
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261213-aries-gpu-v1-6-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-6-dce6149d3a96@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:29:12 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] pmdomain: mediatek: mtk_mfg_remove() checks RPC_PWR_CON on
  eb_always_on
- [Medium] pmdomain: mediatek: mtk_mfg_send_ipi_v1() skips le32 and
  negative checks
- [Medium] pmdomain: mediatek: reinit_completion() in
  mtk_mfg_send_ipi_v1() loses RX
- [Medium] pmdomain: mediatek: unlocked rx_data reads race with RX
  callback memcpy
- [Low] pmdomain: mediatek: mtk_mfg_probe() makes required MT8196 eb clk
  optional
- [Low] pmdomain: mediatek: mtk_mfg_send_ipi_v1() resets 10s timeout on
  each retry
--

commit dccd237b673904312d102f0c120a1c6d85d7431c
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

pmdomain: mediatek: mtk-mfg: Add MT6983

This commit adds support for the MT6983 GPU power domain, implementing the
older GPUEB firmware IPI ABI and handling its always-on GPUEB without a
GHPM power sequence or clock.

> diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdom=
ain/mediatek/mtk-mfg-pmdomain.c
> index 8607da69caf4e..528db6463c501 100644
> --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c

[ ... ]

> @@ -358,6 +407,9 @@ static int mtk_mfg_eb_on(struct mtk_mfg *mfg)
>  	u32 val;
>  	int ret;
> =20
> +	if (mfg->variant->eb_always_on)
> +		return 0;
> +
>  	/*
>  	 * If MFG is already on from e.g. the bootloader, skip doing the
>  	 * power-on sequence, as it wouldn't work without powering it off first.

[Severity: Medium]
Should mtk_mfg_remove() also avoid mtk_mfg_is_powered_on() when
eb_always_on is set?

mtk_mfg_eb_on() bypasses mtk_mfg_is_powered_on() for MT6983, but
mtk_mfg_remove() still calls it unconditionally, reading
mfg->rpc + RPC_PWR_CON for PWR_ACK_M.  On MT6983, where GPUEB is always on
and GPU power is managed via CMD_V1_POWER_CONTROL IPIs, this can either
issue a duplicate power-off IPI when the domain is already off, or skip
mtk_mfg_power_off() and leave the GPU powered on if that register does not
reflect the power state.

[ ... ]

> @@ -667,6 +722,171 @@ static const struct mtk_mfg_variant mtk_mfg_mt8196_=
variant =3D {

[ ... ]

> +static int mtk_mfg_send_ipi_v1(struct mtk_mfg *mfg, struct mtk_mfg_ipi_m=
sg_v1 *msg,
> +			       u32 *reply)
> +{
> +	struct mtk_mfg_ipi_msg_v1 *rx;
> +	int ret, tries;
> +
> +	ret =3D mtk_mfg_ipi_xfer(mfg, msg);
> +	if (ret)
> +		return ret;
> +
> +	rx =3D mfg->gf_mbox->rx_data;
> +
> +	/*
> +	 * The late reply to a request that timed out can still be in flight:
> +	 * drop replies to other commands and wait for the one to this one.
> +	 */
> +	for (tries =3D 0; le32_to_cpu(rx->cmd) !=3D le32_to_cpu(msg->cmd); trie=
s++) {
> +		dev_warn(&mfg->pdev->dev, "Dropping IPI reply for command %u, expected=
 %u\n",
> +			 le32_to_cpu(rx->cmd), le32_to_cpu(msg->cmd));
> +		if (tries =3D=3D 2)
> +			return -EPROTO;

[Severity: Medium]
Can reading rx->cmd and rx->u.return_value directly from gf_mbox->rx_data
race with mtk_mfg_mbox_rx_callback()?

Once a late reply wakes mtk_mfg_ipi_xfer(), mtk_gpueb_mbox_thread() has
already cleared the mailbox IRQ and re-armed RX, so the next reply can
arrive concurrently in the threaded IRQ handler and overwrite rx_data via
memcpy() with no lock:

CPU0                            CPU1 (mtk_gpueb_mbox_thread)
mtk_mfg_send_ipi_v1()
  mtk_mfg_ipi_xfer() /* late A */
                                mtk_mfg_mbox_rx_callback() /* reply B */
                                  memcpy(rx_data, ...) /* cmd */
  rx->cmd =3D=3D msg->cmd
  read rx->u.return_value       <-- torn/stale read from reply A
                                  memcpy(rx_data, ...) /* payload */

Synchronizing rx_data with a lock and snapshotting the message into a local
variable would avoid torn reads.

> +		reinit_completion(&mfg->gf_mbox->rx_done);

[Severity: Medium]
Can reinit_completion() here lose the wakeup for the expected reply and
race with complete()?

wait_for_completion_timeout() already consumed the completion from the
dropped reply.  If the expected reply arrives before reinit_completion()
runs (for example while dev_warn() is logging), reinit_completion() resets
rx_done.done back to 0 without locking:

CPU0                            CPU1 (mtk_gpueb_mbox_thread)
mtk_mfg_send_ipi_v1()
  mtk_mfg_ipi_xfer() /* late A */
  dev_warn(...)
                                mtk_mfg_mbox_rx_callback() /* reply B */
                                  complete(&mb->rx_done)
  reinit_completion(&rx_done)   <-- wipes reply B's completion
  wait_for_completion_timeout() <-- stalls 10 s, returns -ETIMEDOUT

Removing this reinit_completion() (or coordinating it under a lock with the
RX callback) avoids dropping the reply.

> +		if (!wait_for_completion_timeout(&mfg->gf_mbox->rx_done,
> +						 msecs_to_jiffies(mfg->variant->ipi_timeout_ms)))
> +			return -ETIMEDOUT;
> +	}

[Severity: Low]
Does passing the full ipi_timeout_ms on each retry iteration allow a single
IPI to stall for up to 30 seconds?

mtk_mfg_ipi_xfer() already waits up to 10 seconds on MT6983, and this loop
waits a fresh 10 seconds on both retries while msg is only sent once.
Since mtk_mfg_power_on() issues two sequential IPIs under genpd->mlock,
this compounds worst-case uninterruptible stalls up to 60 seconds.
Tracking a single deadline across mtk_mfg_ipi_xfer() and the discard loop
would bound the wait to ipi_timeout_ms.

> +
> +	if (reply)
> +		*reply =3D le32_to_cpu((__force __le32)rx->u.return_value);
> +	else if ((__force s32)rx->u.return_value < 0)
> +		return -EPROTO;

[Severity: Medium]
Does this skip firmware error checking when reply is non-NULL, and miss
le32_to_cpu() on the negative check?

mtk_mfg_v1_read_opp_tables() passes &freq_khz as reply when querying
CMD_V1_GET_FREQ_BY_IDX, and only rejects zero.  If GPUEB returns a negative
error code in the shared return_value/freq union field, it is treated as a
valid frequency, producing a bogus multi-THz OPP on 64-bit kernels or
overflowing unsigned long on 32-bit builds.

In the else-if branch, testing rx->u.return_value without le32_to_cpu()
also breaks on big-endian hosts because the mailbox RX path copies raw
little-endian bytes from MMIO.

[ ... ]

> @@ -978,7 +1217,7 @@ static int mtk_mfg_probe(struct platform_device *pde=
v)
>  		return dev_err_probe(dev, PTR_ERR(mfg->rpc),
>  				     "Couldn't retrieve RPC MMIO registers\n");
> =20
> -	mfg->clk_eb =3D devm_clk_get(dev, "eb");
> +	mfg->clk_eb =3D devm_clk_get_optional(dev, "eb");
>  	if (IS_ERR(mfg->clk_eb))
>  		return dev_err_probe(dev, PTR_ERR(mfg->clk_eb),
>  				     "Couldn't get 'eb' clock\n");

[Severity: Low]
Should the optional "eb" clock lookup be gated on !data->eb_always_on?

The DT binding still requires the "eb" clock for mediatek,mt8196-gpufreq.
Making devm_clk_get_optional() unconditional lets probe succeed with
clk_eb =3D=3D NULL on a misconfigured MT8196 DT, causing mtk_mfg_mt8196_ini=
t()
and mtk_mfg_power_on() to access hardware registers without the EB clock
enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-gpu-=
v1-0-dce6149d3a96@yahoo.com?part=3D6
