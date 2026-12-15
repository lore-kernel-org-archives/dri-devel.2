Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A803606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbLRD0jO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF7C510FD92;
	Tue, 15 Dec 2026 10:55:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F41010FD92
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:55:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3AFAF436D8;
 Tue, 15 Dec 2026 10:55:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38B61F00936;
 Tue, 15 Dec 2026 10:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332149;
 bh=DXrpCn6EdDznxbxhlXeKFba8qxIwLyvwO4jv1sjISkY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LbLRD0jOTZbBf5J/WXlM7GMQuEBqZdhjAnjsHC76cl6SI0Fvh0l8vFua9Ewbo1aYt
 /tDY2Peg4HocWdIxo82urgspMt6+L9izcX/kq/ZWp/pnPIL5UlKVxZ0S8PZuFnfYXH
 TlCFO6QmEM5EfVe1HRw8WEWcBnCcZCBjqU/Q9iI53gg16W69M/0lknC/qLhCYHPerx
 +r6PDf+ztGCu2c8Y+jy9P0bif6AlORzJv4dpoP7La7P8+tcGSqTBV6YsSPrSNmYTlF
 ehc0SEwD5cZejqEaCaUjmofVlXZZ21JebeyLOmbD00WN/TG0linCaNT5AMbXjD2v8r
 5Y2MPAHRZLIJg==
Message-ID: <sashiko-outbox-270434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/15] accel: rocket: Do not kick the RK3568 NPU clock
 to 1 GHz at probe
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-11-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-11-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:55:48 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] accel/rocket: missing Signed-off-by trailer for Co-developed-by
  co-author
- [Medium] arm64: dts: rockchip: rk356x assigned-clocks sets CLK_NPU to
  600 MHz
- [Low] accel/rocket: unsafe rk3568_noc_init() left in earlier commits
  of series
- [Low] accel/rocket: orphaned noc_init kernel-doc line corrupts
  dma_bits doc
- [Low] accel/rocket: missing kernel-doc entry for pc_data_amount_scale
- [Low] accel/rocket: unused of_clk.h include and rocket_core forward
  decl
--

commit 9adffb78701f63dd8c0f1fb3a207b0e7abe29036
Author: Midgy BALON <midgy971@gmail.com>

> accel: rocket: Do not kick the RK3568 NPU clock to 1 GHz at probe
>
> The RK3568 support started the NPU by asking SCMI for 600 MHz and then
> 1 GHz at probe. Drop that callback and leave the rate to the device
> tree (assigned-clocks), and later to devfreq with an OPP table, as on
> the other SoCs.
>
> - 1 GHz is above what the vendor runs this NPU at: its rk356x OPP
>   table has the 1 GHz entry disabled, and in TF-A every rate from
>   600 MHz up comes from the NPU PVTPLL ring, whose length is trimmed
>   per chip from OTP. Requesting it unconditionally, at whatever
>   voltage vdd_npu happens to be at, is not safe.
> - It is not needed to reach the NPU: with the PC_DATA_AMOUNT fix the
>   NPU runs jobs correctly at the 200 MHz assigned in the device tree,
>   with the power domain doing the power-up and NoC de-idle.

[Severity: Medium]
Does the RK3568 NPU actually run at 200 MHz with the current device tree?
Earlier in this series, commit "arm64: dts: rockchip: rk356x: Add the NPU
and" assigns a second clock rate right after the 200 MHz SCMI entry:

arch/arm64/boot/dts/rockchip/rk356x-base.dtsi:rknn_core_0 {
	assigned-clocks =3D <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
	assigned-clock-rates =3D <200000000>, <600000000>;
}

During platform_probe(), of_clk_set_defaults() applies both entries in
order before dev_pm_domain_attach() and rocket_probe().  In
drivers/clk/rockchip/clk-rk3568.c, CLK_NPU and CLK_NPU_PRE_NDFT carry
CLK_SET_RATE_PARENT and propagate to writable CLK_NPU_SRC (which feeds
ACLK_NPU_PRE and ACLK_NPU), so the second entry rewrites RK3568_CLKSEL_CON(=
7)
to 600 MHz without vdd_npu voltage scaling while TF-A SCMI still tracks
200 MHz.  This risks instability on boards whose boot voltage cannot support
600 MHz; dropping the CRU CLK_NPU assignment (matching rk3588-base.dtsi)
would leave the rate at 200 MHz.

> - In this tree the rate set at probe does not last anyway: the core
>   goes back to its boot rate at every runtime suspend.
>
> This removes the noc_init hook from rocket_soc_data again, as RK3568
> was its only user.

[Severity: Low]
Can noc_init and rk3568_noc_init() be dropped directly from commit "accel:
rocket: Add RK3568 SoC support" instead of removing them in a later patch?
Because commit "arm64: dts: rockchip: rk3568-rock-3b: Enable the" enables
rknn_core_0 before this commit, intermediate points in the series still kick
the NPU clock to 1 GHz without voltage scaling at probe, making git bisect
unsafe on RK3568 hardware.  Ordering commit "accel: rocket: Count the RK3568
command stream in single entries" before enabling the DT node would also ke=
ep
each commit self-contained.

> Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
> Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: High]
Every Co-developed-by: trailer must be immediately followed by a matching
Signed-off-by: from that co-author per
Documentation/process/submitting-patches.rst.  Missing Jiaxing Hu's
Signed-off-by: violates the DCO rules and triggers checkpatch BAD_SIGN_OFF
errors.  In addition, Originally-by: is not a standard kernel trailer tag.

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/ro=
cket_core.h
> index f3062ae0af080..d154ac2713505 100644
> --- a/drivers/accel/rocket/rocket_core.h
> +++ b/drivers/accel/rocket/rocket_core.h
> @@ -18,13 +18,11 @@ struct rocket_core;
>   * struct rocket_soc_data - per-SoC configuration data
>   * @num_cores: Number of NPU cores in this SoC.
>   * @dma_bits: Physical address width reachable by the NPU's AXI master.
> - * @noc_init: Optional callback to bring up the NPU before it is reachab=
le.
>   *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
>   */

[Severity: Low]
Does removing only the first line of @noc_init leave its continuation line
attached to @dma_bits?  Generated kernel-doc now describes dma_bits as
starting the RK3568 PVTPLL compute clock via SCMI.

>  struct rocket_soc_data {
>  	unsigned int num_cores;
>  	unsigned int dma_bits;
> -	int (*noc_init)(struct rocket_core *core);
>  	/*
>  	 * PC_DATA_AMOUNT counts the command stream in units of this many
>  	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.

[Severity: Low]
Is pc_data_amount_scale missing a @pc_data_amount_scale: entry in the
struct rocket_soc_data kernel-doc block?  Because the struct has a /**
comment, scripts/kernel-doc under W=3D1 warns that pc_data_amount_scale is =
not
described.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index 9f567082c6dc2..250f4225e8578 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -253,32 +253,9 @@ static void rocket_remove(struct platform_device *pd=
ev)
>  	}
>  }
> =20
> -/*
> - * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
> - * with a real rate change (an intermediate rate defeats the clock
> - * framework's unchanged-rate shortcut).  Powering on and de-idling the =
NPU
> - * NoC are handled by the power domain (genpd) before the NPU is accesse=
d.
> - */
> -static int rk3568_noc_init(struct rocket_core *core)
> -{
> -	struct clk *npu_clk;
> -
> -	npu_clk =3D of_clk_get_by_name(core->dev->of_node, "npu");
> -	if (IS_ERR(npu_clk))
> -		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
> -				     "failed to get the NPU SCMI clock\n");
> -
> -	clk_set_rate(npu_clk, 600000000UL);
> -	clk_set_rate(npu_clk, 1000000000UL);
> -	clk_put(npu_clk);
> -
> -	return 0;
> -}
> -
>  static const struct rocket_soc_data rk3568_soc_data =3D {
>  	.num_cores =3D 1,
>  	.dma_bits =3D 32,
> -	.noc_init =3D rk3568_noc_init,
>  	.pc_data_amount_scale =3D 1,
>  };

[Severity: Low]
Are #include <linux/of_clk.h> in drivers/accel/rocket/rocket_drv.c and the
forward declaration struct rocket_core; in drivers/accel/rocket/rocket_core=
.h
still needed?  With rk3568_noc_init() and noc_init removed, neither has any
remaining users.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D10
