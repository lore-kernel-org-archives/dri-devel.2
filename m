Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FBA606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 09:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QS6JAZX1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D31F10E28D;
	Sun, 13 Dec 2026 09:19:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04ACA10E28D
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 09:19:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EE7F961217;
 Sun, 13 Dec 2026 09:19:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047DF1F01563;
 Sun, 13 Dec 2026 09:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797153590;
 bh=ZTJcMNlRuzmITWpAICYq7kP+O5byPyFd4WBCVMV1bzg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QS6JAZX1zKdfesf/SlXn9A7MoWHXJK6qKmWoij6uzMgJsi1GIr4sQT/Bxgv3fLzc6
 0/mdUlPO4RlEIW24uHgsGhlUcid9SUZogOrmDjlUW9KtIJX2glqijH+rR1nmRL4zn8
 rT1xQKRYPEuti9rbVsh1hyIApo8quXNKBHF1RdoewYKIsR6FFMWdFm1DfKglxwO7uv
 qndW8v+WCZmTNSEsxrJjEbfQ+0C3t94uwKXM/yPmpRk3bhGQOwvTACKFVRaZjFadvd
 YOvqU2sT2gV/k5qNVbcQoER7eC4Lmf9ajJYY9hAABxy5eNd0gQz+cU+9IRdqUaf/Mq
 +NnCmFEzbYTow==
Message-ID: <sashiko-outbox-266537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] pmdomain: mediatek: mtk-mfg: Move the firmware ABI
 to the variant
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261213-aries-gpu-v1-5-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-5-dce6149d3a96@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:19:47 +0000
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
- [Medium] pmdomain: mediatek: mtk-mfg: unlocked reinit_completion() and
  rx_data race
--

commit 06f0b0063d65d00375abff754cb2fce0fb63894a
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

pmdomain: mediatek: mtk-mfg: Move the firmware ABI to the variant

This commit moves the GPUEB IPI operations and shared memory offsets into
struct mtk_mfg_variant, factors out IPI send and wait into
mtk_mfg_ipi_xfer(), and reinitializes rx_done before sending each request.

> diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdom=
ain/mediatek/mtk-mfg-pmdomain.c
> index a52e71b3912af..8607da69caf4e 100644
> --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c

[ ... ]

> @@ -420,6 +432,33 @@ static int mtk_mfg_eb_off(struct mtk_mfg *mfg)
>  	return 0;
>  }
> =20
> +/* Send @msg on the gpufreq channel and wait for the reply to land in rx=
_data */
> +static int mtk_mfg_ipi_xfer(struct mtk_mfg *mfg, void *msg)
> +{
> +	struct device *dev =3D &mfg->pdev->dev;
> +	unsigned long wait;
> +	int ret;
> +
> +	/*
> +	 * A reply that arrived after a previous request timed out has already
> +	 * completed rx_done: don't take it for the reply to this one.
> +	 */
> +	reinit_completion(&mfg->gf_mbox->rx_done);
> +
> +	ret =3D mbox_send_message(mfg->gf_mbox->ch, msg);
> +	if (ret < 0) {
> +		dev_err(dev, "Cannot send GPUFreq IPI command: %pe\n", ERR_PTR(ret));
> +		return ret;
> +	}
> +
> +	wait =3D wait_for_completion_timeout(&mfg->gf_mbox->rx_done,
> +					   msecs_to_jiffies(mfg->variant->ipi_timeout_ms));
> +	if (!wait)
> +		return -ETIMEDOUT;
> +
> +	return 0;
> +}

[Severity: Medium]
Can reinit_completion(&mfg->gf_mbox->rx_done) race with a late reply in
mtk_mfg_mbox_rx_callback()?

reinit_completion() writes rx_done.done without taking rx_done.wait.lock,
while complete() in mtk_mfg_mbox_rx_callback() (invoked asynchronously from
mtk_gpueb_mbox_thread() -> mbox_chan_received_data()) increments it under
that lock.  When a previous request times out and its late reply arrives
around reinit_completion(), the two race on rx_done.done, or the new
request wakes immediately on the stale reply:

CPU0 (mtk_mfg_send_ipi)           CPU1 (mtk_gpueb_mbox_thread)
mtk_mfg_ipi_xfer()
  reinit_completion(&rx_done)
                                  mtk_mfg_mbox_rx_callback()  [late reply]
                                    memcpy(rx_data, mssg, ...)
                                    complete(&rx_done)  <-- data race
  mbox_send_message(...)
  wait_for_completion_timeout()   <-- wakes on stale reply
msg =3D gf_mbox->rx_data
                                  mtk_mfg_mbox_rx_callback()  [new reply]
                                    memcpy(rx_data, ...)  <-- data race
if (msg->u.return_value < 0)

Once mtk_mfg_ipi_xfer() wakes on the stale reply, mtk_mfg_send_ipi() reads
msg->u.return_value from gf_mbox->rx_data without locking while
mtk_mfg_mbox_rx_callback() can concurrently overwrite rx_data when the real
reply arrives, returning an erroneous IPI status or leaving rx_done
signaled for the next transfer.

Synchronizing request state and rx_data copies between mtk_mfg_ipi_xfer()
and mtk_mfg_mbox_rx_callback() with a spinlock (ignoring replies when no
request is active) would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-gpu-=
v1-0-dce6149d3a96@yahoo.com?part=3D5
