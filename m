Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0440606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTnX4pJA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D51D10E707;
	Tue, 22 Dec 2026 12:47:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20EA910E707
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:47:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E11A2609CB;
 Tue, 22 Dec 2026 12:47:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8278E1F000D9;
 Tue, 22 Dec 2026 12:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797943624;
 bh=3TaYFx6SOkIWbgc1Bo3pa5mL+oHO8aKPoQyHZUVgi14=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eTnX4pJAQmcWvVK3fQ7jJ1aOo8BycWcRLOUaiwwrYOvmuvStxdgDiJZ9cxQrZw1cU
 typuQRHqrhFk9E8yQnzgCLJkNOULk0e6+YVs/kSZKO3hdvNpVuedpCqx0Q6CSaxKW3
 v+N51Z1oUTd2IJoBpRNztfecqxGTf21QbJSyJD7+aHRaE8WW5D+feDpON6dfQOuard
 DENcVJk+i8l/9LKDRoOeOjNBgexpvj0qUw5tFD1Xolqg693ZxQnsTkRltsgRvO14AN
 f4DNTB1gRHx4tf8nQAYa0X5E4Ug0AYhSTTHo9K9+BhSljxAo6wLTpv4+N7jZYkQc/6
 KAkrRMc7TrhzQ==
Message-ID: <sashiko-outbox-284301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/09] accel: rocket: Add RK3568 SoC support
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222123341.89205-4-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
 <20261222123341.89205-4-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:47:02 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] accel/rocket: missing pc_data_amount_scale in rk3588_soc_data
  breaks RK3588
- [Medium] accel/rocket: commit message omits pc_data_amount_scale
  register/UAPI changes
- [Low] accel/rocket: undocumented rockchip,rk3568-rknn-core DT
  compatible
--

commit bbb4bcb06893552f786d3466604ff6d8735a4846
Author: Midgy BALON <midgy971@gmail.com>

> accel: rocket: Add RK3568 SoC support
>
> The RK3568 has a single core of the same NVDLA-derived NPU IP as the
> RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
> compatible.
>
> Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
> TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
> later to devfreq with an OPP table, as on the other SoCs, instead of
> changing it at probe time.  The NPU works correctly at the 200 MHz
> assigned in the device tree, with the power domain doing the power-up
> and NoC de-idle, so no driver-side clock kick is needed.
>
> Powering on and de-idling the NPU NoC are left to the power domain
> (genpd), which performs them when the IOMMU supplier is resumed, so the
> driver does not poke the PMU directly.
>
> Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Medium]
Should the commit message describe the pc_data_amount_scale changes?

The diff adds pc_data_amount_scale to struct rocket_soc_data, halves the
maximum regcmd_count accepted by rocket_copy_tasks() on RK3568, and changes
the REG_PC_REGISTER_AMOUNTS formula in rocket_job_hw_submit(), none of which
is mentioned in the commit message.

These changes appear to belong in the later commit "accel: rocket: Count the
RK3568 command stream in single entries", whose commit message describes
them.

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index c2de13f6f551e..9915e6db8e79e 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -253,12 +253,19 @@ static void rocket_remove(struct platform_device *p=
dev)
>  	}
>  }
> =20
> +static const struct rocket_soc_data rk3568_soc_data =3D {
> +	.num_cores =3D 1,
> +	.dma_bits =3D 32,
> +	.pc_data_amount_scale =3D 1,
> +};
> +
>  static const struct rocket_soc_data rk3588_soc_data =3D {
>  	.num_cores =3D 3,
>  	.dma_bits =3D 40,
>  };

[Severity: High]
Does leaving pc_data_amount_scale unset in rk3588_soc_data break RK3588 job
submission?

With pc_data_amount_scale left at 0, rocket_copy_tasks() computes
max_regcmds as 0 and rejects every valid task with -EINVAL, while
rocket_job_hw_submit() would divide by zero if reached with scale =3D=3D 0.

The later commit "accel: rocket: Count the RK3568 command stream in single
entries" adds .pc_data_amount_scale =3D 2 here, so this regression breaks g=
it
bisect on RK3588 across the intermediate commits.

> =20
>  static const struct of_device_id dt_match[] =3D {
> +	{ .compatible =3D "rockchip,rk3568-rknn-core", .data =3D &rk3568_soc_da=
ta },
>  	{ .compatible =3D "rockchip,rk3588-rknn-core", .data =3D &rk3588_soc_da=
ta },
>  	{}
>  };

[Severity: Low]
Should rockchip,rk3568-rknn-core be documented in the devicetree binding?

Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml still
lists only rockchip,rk3588-rknn-core, which causes checkpatch warnings and
dtbs_check failures for RK3568 device trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123341.8920=
5-1-midgy971@gmail.com?part=3D3
