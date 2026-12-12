Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B4E606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyUQdeqI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B810E10E107;
	Sat, 12 Dec 2026 18:42:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30D8F10E5FE
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:42:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 32576612A5;
 Sat, 12 Dec 2026 18:42:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9B41F01562;
 Sat, 12 Dec 2026 18:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797100943;
 bh=ctBb3beoNuWAZ9Y+vrhZHnF3ZXcd8ABFbUuZr5BZlTY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RyUQdeqIqh+dNVQ3r9AmrqEhPBVAvYsGnV3MCxHi+7VN+B7xTdeIsVe/3RzJbFWIo
 VfKjlF5GZlntR0LHShbI1a4MvEHrJXE+LXQxJAsVgxl+Pdo9b4eCD5QXGQXRCwmNVv
 twTGcWXZT0MC7+o4t3qUCIXoBGI3C1fkP/11pIuBS2+5VsaNfh3cFi7Y/kd+t0XCd8
 E2JxFwqRRUfXRrQ7kZyFQWjse9aydwmO6Rml2AD1L04aqelXcAJlyU8VJXt+mjBx+a
 Qn5+6Nnf2pmkeCOCKbsFgAZghruw75FYUrp1DBPyF66s8zsJ53O5fsQtFp+iHKmZtf
 04nUJM52MPR7w==
Message-ID: <sashiko-outbox-265905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 06/23] drm/bridge: synopsys: dw-dp: Fix AUX transfer
 timeout race condition
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-6-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-6-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:42:23 +0000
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
- [Medium] drm/bridge: dw-dp: uncleared AUX_REPLY_EVENT before
  synchronize_irq()
--

commit 3e4c3b2bcb48e2449ba602d1024da2638b7a7142
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: synopsys: dw-dp: Fix AUX transfer timeout race condition

This commit reinitializes dp->complete before starting each AUX transfer
and resets the AUX controller followed by synchronize_irq() on timeout.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index 10777ac5d0005..5a1138d7fc520 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c

[ ... ]

> @@ -1491,6 +1493,10 @@ static ssize_t dw_dp_aux_transfer(struct drm_dp_au=
x *aux,
>  	status =3D wait_for_completion_timeout(&dp->complete, timeout);
>  	if (!status) {
>  		dev_err(dp->dev, "timeout waiting for AUX reply\n");
> +		regmap_set_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL, AUX_RESET);
> +		fsleep(10);
> +		regmap_clear_bits(dp->regmap, DW_DP_SOFT_RESET_CTRL, AUX_RESET);
> +		synchronize_irq(dp->irq);
>  		return -ETIMEDOUT;
>  	}

[Severity: Medium]
Can a stale AUX_REPLY_EVENT still complete the next AUX transfer after
synchronize_irq() returns?

DW_DP_GENERAL_INTERRUPT is a top-level write-1-to-clear status register,
so pulsing AUX_RESET may not clear a late AUX_REPLY_EVENT latched after
wait_for_completion_timeout() expires.  synchronize_irq() only waits for
in-progress and active IRQs (IRQCHIP_STATE_ACTIVE), not pending ones.

CPU0                                    CPU1
dw_dp_aux_transfer()
  wait_for_completion_timeout() -> 0
  dev_err(...)
  [AUX_REPLY_EVENT latches; IRQ pending]
  pulse AUX_RESET
  synchronize_irq(dp->irq) -> returns
  return -ETIMEDOUT
drm_dp_dpcd_access() [immediate retry]
  dw_dp_aux_transfer()
    reinit_completion(&dp->complete)
    regmap_write(..., DW_DP_AUX_CMD, ...)
                                        dw_dp_irq()
                                          clear stale AUX_REPLY_EVENT
                                          complete(&dp->complete)
    wait_for_completion_timeout()  <-- wakes on stale completion

Because drm_dp_dpcd_access() retries immediately without sleeping on
-ETIMEDOUT, dw_dp_irq() can service the stale AUX_REPLY_EVENT after the
retry starts, waking wait_for_completion_timeout() early and causing
stale or corrupted DPCD or EDID reads.

Masking AUX_REPLY_EVENT_EN, pulsing AUX_RESET, clearing AUX_REPLY_EVENT
with regmap_write(), calling synchronize_irq(), and then re-enabling
AUX_REPLY_EVENT_EN would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D6
