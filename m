Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD5F606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLO/aC29
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9247610E2C8;
	Wed, 30 Dec 2026 06:47:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A18AE10E7C7
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:47:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6BADC42EF8;
 Wed, 30 Dec 2026 06:47:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0601F000D9;
 Wed, 30 Dec 2026 06:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798613230;
 bh=OFmvd7b3IM9dUkYL38LN3zomV0WVpzG2gUlgYqNpnu8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aLO/aC29ZesXEFVCyswWDp4McjgDsOBVYwBBz6ywfa1rBIRrzUOqfJxwR/16Yejvy
 5FhoDtqFQcZ1X70Kfrx9XyBS+2/MARQDKiWSOXW20arHVTnSkibFxOKC7RLIRjkb9i
 ivH2vDIbiFwhbCUVWvH37qZD7rok7lMZ2xeXM7bJG0Ct+3z65Wa38JECTEsYLt4XA5
 hEolO40JO/9/f9X9WnYjWnGoSbsf2QZ1W93u7AjXIjmhzLZvPrESN/oJUDUjLihfSY
 ReiXFTC0w/202cPulKG1FJLtfPdNu5pmiVEc9IJ8Y4WUJoFM3ycrBGy8mCM3y5YKKw
 TAsl49qTREJmQ==
Message-ID: <sashiko-outbox-292385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 25/25] arm64: dts: qcom: hawi: Add DCP support
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-25-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-25-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:47:09 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] arm64: dts: qcom: hawi: unparsed iommu-ranges on dcp_virtio
- [High] arm64: dts: qcom: hawi: display-subsystem inherits dma-coherent
- [Medium] arm64: dts: qcom: hawi: dcp-power enabled in dtsi with empty
  endpoint
- [Medium] drm/msm/dcp: dcp_dpu_kms_destroy() detaches kms->vm before
  unmapping DCS
- [Medium] drm/msm/dcp: double msm_kms_init() leaks workqueue and
  kthread workers
- [Medium] drm/msm/dcp: OF node refcount leak on dcp_np in
  dcp_dsi_bridge_init()
- [Medium] arm64: dts: qcom: hawi: dcp_virtio bypasses soc@0 36-bit
  dma-ranges
- [Medium] drm/msm/dcp: dcp_dsi_dual_map_buf() maps DCS IOVAs without
  reserving in kms->vm
- [Low] arm64: dts: qcom: hawi: sde_disp0_vdd_active violates pmic-gpio
  schema
- [Low] arm64: dts: qcom: hawi: duplicate panel sleep pinctrl and
  missing reset state
- [Low] arm64: dts: qcom: hawi: duplicate tlmm block, unsorted nodes,
  raw macros
- [Low] arm64: dts: qcom: hawi: use DT macros instead of raw IPCC and
  PMIC GPIO IDs
--

commit 731b8aeb9fa75d3d2dbbcaf4f4bd3b83f35df9e9
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

arm64: dts: qcom: hawi: Add DCP support

This commit adds Qualcomm DCP transport, VirtIO-MMIO, display-subsystem,
and DSI panel nodes to the Hawi SoC and MTP board devicetrees.

> diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/=
qcom/hawi-mtp.dts
> index c38e5fab7a2cb..50484d006db6b 100644
> --- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts

[ ... ]

> @@ -995,3 +1007,99 @@ &usb_dp_qmpphy {
>  &usb_dp_qmpphy_out {
>  	remote-endpoint =3D <&pmic_glink_ss_in>;
>  };
> +
> +&dcp_dsi0 {
> +	panel@0 {
> +		compatible =3D "novatek,nt37801";
> +		reg =3D <0>;
> +
> +		pinctrl-0 =3D <&sde_te_active &sde_esync0_suspend
> +			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
> +			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
> +		pinctrl-1 =3D <&sde_te_active &sde_esync0_suspend
> +			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
> +			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
> +		pinctrl-names =3D "default", "sleep";
> +
> +		vddio-supply =3D <&vreg_l12b_1p8>;
> +		vci-supply =3D <&vreg_l13b_3p0>;
> +		vdd-supply =3D <&display_panel_vdd>;
> +
> +		reset-gpios =3D <&tlmm 210 GPIO_ACTIVE_LOW>;

[Severity: Low]
Is pinctrl-1 ("sleep") meant to configure suspend pin states here?
Currently pinctrl-1 lists the exact same six phandles as pinctrl-0
("default"), so the sleep state changes no pins, and reset-gpios
(tlmm 210) has no TLMM pinctrl state for its drive-strength and bias.
Either add distinct suspend and reset pinctrl states or drop the
duplicate sleep state.

[ ... ]

> +&pmd8028_e1_gpios {
> +	sde_disp0_vdd_active: sde_disp0_vdd_active {
> +		pins =3D "gpio2";
> +		function =3D "normal";
> +		input-disable;
> +		output-enable;
> +		bias-disable;
> +		power-source =3D <2>;
> +		qcom,drive-strength =3D <2>;
> +	};
> +};

[Severity: Low]
Will sde_disp0_vdd_active fail dtbs_check against qcom,pmic-gpio.yaml?
The binding sets additionalProperties: false and requires child pin
state nodes to end in -state, so this node should use hyphens and the
-state suffix (sde-disp0-vdd-active-state).  The raw <2> for
qcom,drive-strength can also use PMIC_GPIO_STRENGTH_MED from the
already-included qcom,pmic-gpio.h.

[ ... ]

> +&tlmm {
> +	sde_te_active: sde-te-active-state {
> +		pins =3D "gpio86";
> +		function =3D "mdp_vsync";
> +		drive-strength =3D <2>;
> +		bias-pull-down;
> +	};
> +
> +	sde_esync0_suspend: sde-esync0-suspend-state {
> +		pins =3D "gpio88";
> +		function =3D "mdp_esync0";
> +		drive-strength =3D <2>;
> +		bias-pull-down;
> +	};
> +
> +};

[Severity: Low]
hawi-mtp.dts already has an &tlmm override block earlier in the file;
sde_te_active and sde_esync0_suspend should be merged into it instead of
appending a duplicate &tlmm block.  The new override blocks and the new
regulator-display-panel-vdd and dcp-power root nodes are also placed out
of the alphabetical order used by the rest of hawi-mtp.dts and
hawi.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 77d704fa6cf74..523355c605460 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
> @@ -6854,4 +6854,56 @@ timer {
>  			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
>  			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
>  	};
> +
> +	dcp-power {
> +		compatible =3D "qcom,dcp-power";
> +		#address-cells =3D <2>;
> +		#size-cells =3D <2>;
> +		ranges;

[Severity: Medium]
Does placing dcp-power at the root node bypass soc@0's 36-bit
dma-ranges?

In hawi.dtsi, soc@0 declares dma-ranges =3D <0x0 0x0 0x0 0x0 0x10 0x0>,
which clamps all other apps_smmu clients to 36 bits.  With dcp-power
under / and no dma-ranges, of_dma_get_range() returns -ENODEV and leaves
dev->bus_dma_limit unset on dcp_virtio while virtio_mmio_probe() sets a
64-bit DMA mask.  Because iommu-ranges is not parsed by the kernel,
iommu_dma_alloc_iova() allocates top-down from the full Stage-1 SMMU VA
aperture, which can exceed the 36-bit SoC bus width and truncate upper
IOVA bits.  Consider adding dma-ranges to dcp-power (and its binding) or
placing it under soc@0.

> +
> +		mboxes =3D <&ipcc 13 5>;
> +		interrupt-parent =3D <&ipcc>;
> +		interrupts =3D <13 5 IRQ_TYPE_EDGE_RISING>;

[Severity: Low]
Can mboxes and interrupts use IPCC_MPROC_DCP from the already-included
hawi-ipcc.h instead of the raw client ID 13, matching the rest of
hawi.dtsi?  Similarly, sde_disp0_vdd_active in hawi-mtp.dts hardcodes
qcom,drive-strength =3D <2> instead of PMIC_GPIO_STRENGTH_MED.

> +
> +		dcp_virtio: virtio@9be8000 {
> +			compatible =3D "virtio,mmio";
> +			reg =3D <0x0 0x09be8000 0x0 0x1000>;
> +			interrupt-parent =3D <&intc>;
> +			interrupts =3D <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
> +			iommus =3D <&apps_smmu 0x15a3 0x0>;

[Severity: Medium]
Does enabling dcp_virtio trigger a double msm_kms_init() that leaks a
workqueue and kthread workers on every boot?

dcp_virtio_probe() calls msm_kms_init(&dcp_kms->base,
&dcp_dpu_kms_funcs), which allocates kms->wq and the pending_timers
kthread workers.  Later probe error paths never call msm_kms_destroy(),
and on normal component bind dcp_kms_init() calls msm_kms_init() a
second time on dcp_kms->base, overwriting and leaking the first
workqueue and kthread workers.

> +			iommu-ranges =3D <0x0 0x84000000 0x0 0x04000000>;

[Severity: High]
Does anything in the kernel actually parse or enforce iommu-ranges?

No C code in drivers/of/, drivers/iommu/, drivers/virtio/, or
drivers/gpu/drm/msm/dcp/ reads iommu-ranges (of_iommu_get_resv_regions()
only parses memory-region nodes with iommu-addresses).  With
virtio_mmio_probe() setting a 64-bit DMA mask, iommu_dma_alloc_iova()
allocates VirtIO vrings, HFI pools in dcp_hfi_init(), and DSI DCS
buffers top-down from the end of the SMMU aperture instead of within
[0x84000000, 0x88000000), causing SMMU faults or firmware DMA failures.

> +			dma-coherent;
> +
> +			display-subsystem {
> +				compatible =3D "virtio,device34";
> +				iommus =3D <&apps_smmu 0x400 0x2>;

[Severity: High]
Does display-subsystem unintentionally inherit dma-coherent from
dcp_virtio?

dcp_subsystem_dev_init() runs of_dma_configure_id() on
display-subsystem, and of_dma_is_coherent() walks up to dcp_virtio and
marks dcp_subsystem_dev as DMA coherent.  Because dcp_subsystem_dev is
used as drm_dev_dma_dev(), iommu_dma_sync_sg_for_device() skips CPU
cache cleaning on freshly zeroed MSM_BO_WC shmem pages in get_pages(),
while msm_gem_pgprot() still maps them write-combining (Normal
Non-Cacheable).  On ARM64 that creates CPU cache aliasing that can leak
stale DRAM contents to userspace or corrupt framebuffer writes when
dirty cached zeroes are evicted.  Should display-subsystem specify
dma-noncoherent?

> +
> +				#address-cells =3D <1>;
> +				#size-cells =3D <0>;
> +
> +				ports {
> +					#address-cells =3D <1>;
> +					#size-cells =3D <0>;
> +
> +					port@1 {
> +						reg =3D <1>;
> +						dcp_intf1_out: endpoint {
> +						};
> +					};
> +				};

[Severity: Medium]
Should dcp-power be labeled and marked status =3D "disabled" in hawi.dtsi
(and enabled in hawi-mtp.dts), and should the empty dcp_intf1_out
endpoint be omitted until a board connects a panel?

As written, dcp-power is enabled unconditionally in the SoC dtsi, which
contradicts the commit message and causes dcp_power_probe() to block up
to 10 seconds waiting for an IPCC wake response on boards without DCP
firmware.  The empty endpoint also fails qcom,dcp.yaml validation
(remote-endpoint is required) and causes dcp_dpu_kms_init_dsi_bridges()
to register an unbindable dsi@0 component match when no panel is
attached.

> +
> +				interface@1 {
> +					reg =3D <1>;
> +					#address-cells =3D <1>;
> +					#size-cells =3D <0>;
> +
> +					dcp_dsi0: dsi@0 {
> +						reg =3D <0>;
> +						#address-cells =3D <1>;
> +						#size-cells =3D <0>;
> +					};
> +				};

[Severity: Medium]
Can GEM framebuffer allocations in kms->vm collide with the dual-mapped
DSI DCS buffers?

dcp_dpu_kms_hw_init() calls dcp_dsi_bridge_map_buffers() ->
dcp_dsi_dual_map_buf(), which maps dcs_tx_iova and dcs_rx_iova directly
into display-subsystem's IOMMU domain without reserving those intervals
in kms->vm's drm_mm allocator ([0x1000, 0x100000000)).  Because
iommu-ranges places dcp_virtio's window at [0x84000000, 0x88000000)
inside that range, msm_gem_vma_new() can allocate an overlapping GEM
VMA, triggering WARN_ON and -EEXIST in arm_lpae_map_pages() when pinning
the framebuffer.

[Severity: Medium]
Does dcp_dpu_kms_destroy() detach kms->vm before unmapping the DSI DCS
buffers?

Unlike the error path in dcp_dpu_kms_hw_init(), dcp_dpu_kms_destroy()
detaches and frees kms->vm without calling
dcp_dsi_bridge_unmap_buffers(), leaving dsi_bridge->dcs_mapped set.  On
dcp_component_unregister(), dcp_dpu_kms_cleanup_bridges() then calls
iommu_unmap() on the restored default domain instead of the display
domain, and on component rebind dcp_dsi_bridge_map_buffers() returns
early without mapping the DCS buffers into the new display domain.

[Severity: Medium]
Does the err_unwind_dma path in dcp_dsi_bridge_init() leak the OF node
reference on dcp_np?

dcp_dsi_bridge_init() acquires a reference via of_node_get(dcp_np)
before allocating the DCS DMA buffers and registering the MIPI DSI host,
but err_unwind_dma never calls of_node_put(dsi_bridge->dcp_np).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D25
