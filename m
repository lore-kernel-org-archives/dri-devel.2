Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D2F606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE1mMx9H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92C1510F5B7;
	Thu, 24 Dec 2026 06:38:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E266F10F5B7
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:37:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DF6586021C;
 Thu, 24 Dec 2026 06:37:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39FC91F000D9;
 Thu, 24 Dec 2026 06:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798094274;
 bh=tUdGvI+YItXzbbjFaPY+K7TS5pwIp5T3essVqxZ9Mxs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eE1mMx9HZJL7VRiy+jW91HOcqx5veDYgscwt93+RAwztpivfl9OBO1oo68Z/19VS7
 Ldp4c19faqLt1Ljwo1Fd/QYURw++oXwV2tyDcSKyh9s6aBKekXiuQKwjCBFjLTsAHS
 rD0UuT7lWG+F+ZVFyOGrdaQSL5Hwr9+thk3AQd2A/FurmVr4X45KxH0FxLqbT4+R/y
 1OK0uw0TIixt1bqkX4FUgryDFO1GQe8hLfZfQ/97ATeCK3iwEg1do5SMpR8mRK15fh
 7e/lqElYbqmZ8O+TOrm5zuEuGXSvdhJ7EFpgv6HM1EWXIpLSv9JdUQRnze/pWWpO3y
 wygUQRhNqbkjA==
Message-ID: <sashiko-outbox-286943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 25/25] arm64: dts: qcom: hawi: Add DCP support
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-25-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-25-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:37:53 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] arm64: dts: qcom: hawi: unparsed iommu-ranges on dcp_virtio
- [High] drm/msm/dcp: component_mutex self-deadlock in
  dcp_dpu_kms_cleanup_bridges()
- [High] drm/msm/dcp: unreserved IOVA and missing IOMMU_CACHE in
  dcp_dsi_dual_map_buf()
- [High] arm64: dts: qcom: hawi: display-subsystem inherits dma-coherent
- [Medium] arm64: dts: qcom: hawi: dcp enabled in dtsi with empty
  endpoint
- [Medium] drm/msm/dcp: double msm_kms_init() and pm_runtime_enable()
  leak and warn
- [Medium] drm/msm/dcp: OF node refcount leak of dcp_np in
  dcp_dsi_bridge_init()
- [Medium] arm64: dts: qcom: hawi: dcp_virtio bypasses soc@0 36-bit
  dma-ranges
- [Low] arm64: dts: qcom: hawi: sde_disp0_vdd_active violates pmic-gpio
  schema
- [Low] arm64: dts: qcom: hawi: duplicate tlmm block and unsorted DT
  nodes
- [Low] arm64: dts: qcom: hawi: duplicate panel sleep pinctrl and
  missing reset state
- [Low] arm64: dts: qcom: hawi: raw IPCC client ID 13 used instead of
  IPCC_MPROC_DCP
--

commit d58f31e7f12dbf1b6d0478273abd811cd5873fd3
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

arm64: dts: qcom: hawi: Add DCP support

This commit adds the Qualcomm DCP power, VirtIO-MMIO, and display-subsystem
nodes to hawi.dtsi and hooks up the Novatek NT37801 DSI panel on hawi-mtp.d=
ts.

> diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/=
qcom/hawi-mtp.dts
> index c38e5fab7a2cb..50484d006db6b 100644
> --- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts

[ ... ]

> @@ -995,3 +1007,99 @@ &usb_dp_qmpphy {

[ ... ]

> +&dcp_dsi0 {
> +	panel@0 {
> +		compatible =3D "novatek,nt37801";
> +		reg =3D <0>;

[Severity: High]
Does attaching a MIPI DSI panel to dcp_dsi0 trigger a component_mutex
self-deadlock in dcp_dpu_kms_cleanup_bridges()?

Once panel-novatek-nt37801 calls devm_mipi_dsi_attach(), device removal or
unbind re-enters component_del() while component_master_del() already holds
component_mutex:

dcp_virtio_remove()
  component_master_del()
    mutex_lock(&component_mutex)
    ...
    dcp_dpu_kms_destroy()
      dcp_dpu_kms_cleanup_bridges()
        mipi_dsi_host_unregister()
          dcp_dsi_host_detach()
            component_del()
              mutex_lock(&component_mutex)  <-- self-deadlock

The same deadlock occurs on error or -EPROBE_DEFER in
dcp_dpu_kms_setup_bridges() under component_master_add_with_match(), which
also tears down dsi_host_dev prematurely on defer.  Since
dcp_component_register() and dcp_component_unregister() already clean up
bridges outside component_mutex, dropping the cleanup calls inside the
component callbacks should avoid this.

> +
> +		pinctrl-0 =3D <&sde_te_active &sde_esync0_suspend
> +			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
> +			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
> +		pinctrl-1 =3D <&sde_te_active &sde_esync0_suspend
> +			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
> +			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
> +		pinctrl-names =3D "default", "sleep";

[ ... ]

> +		reset-gpios =3D <&tlmm 210 GPIO_ACTIVE_LOW>;

[Severity: Low]
Why is pinctrl-1 ("sleep") an exact copy of pinctrl-0 ("default"), and
should reset-gpios (tlmm 210) also have a pinctrl state?

Any future switch to the sleep state would apply the active pin settings,
and leaving tlmm 210 without a pinctrl state leaves its bias and drive
strength at bootloader defaults.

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

That binding sets additionalProperties: false and requires child pin state
nodes to match '-state$', so this node should use hyphens and end with
-state.  In the same node, qcom,drive-strength =3D <2> can use
PMIC_GPIO_STRENGTH_MED from dt-bindings/pinctrl/qcom,pmic-gpio.h.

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
Can these pin states be merged into the existing &tlmm block in
hawi-mtp.dts instead of adding a second &tlmm node?

The newly added &label blocks in hawi-mtp.dts, display_panel_vdd in the
root node of hawi-mtp.dts, and dcp-power in hawi.dtsi are also placed out
of alphabetical order relative to the rest of those files.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 77d704fa6cf74..ca4effff845ca 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
> @@ -6854,4 +6854,58 @@ timer {

[ ... ]

> +	dcp: dcp-power {
> +		compatible =3D "qcom,dcp-power";
> +		#power-domain-cells =3D <0>;
> +		#address-cells =3D <2>;
> +		#size-cells =3D <2>;
> +		ranges;

[Severity: Medium]
Does placing dcp-power directly under / instead of soc@0 leave dcp_virtio
without Hawi's 36-bit dma-ranges?

Without dma-ranges in its ancestry, dev->bus_dma_limit stays 0 while
virtio_mmio_probe() sets a 64-bit DMA mask.  iommu_dma_alloc_iova() then
allocates top-down from the full Stage-1 SMMU aperture, truncating upper
IOVA bits on apps_smmu configurations wider than 36 bits.

> +
> +		mboxes =3D <&ipcc 13 5>;
> +		mbox-names =3D "dcp-power-tx";
> +		interrupts-extended =3D <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
> +		interrupt-names =3D "dcp-power-rx";

[Severity: Low]
Should these IPCC references use IPCC_MPROC_DCP from hawi-ipcc.h instead of
the raw client ID 13, matching the other &ipcc users in hawi.dtsi?

> +
> +		dcp_virtio: virtio@9be8000 {
> +			compatible =3D "virtio,mmio";
> +			reg =3D <0x0 0x09be8000 0x0 0x1000>;
> +			interrupts =3D <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
> +			power-domains =3D <&dcp>;
> +			iommus =3D <&apps_smmu 0x15a3 0x0>;
> +			iommu-ranges =3D <0x0 0x84000000 0x0 0x04000000>;

[Severity: High]
Does anything in the kernel actually parse iommu-ranges on dcp_virtio?

iommu_dma_init_domain() only constrains IOVAs from dma-ranges and
memory-region nodes with iommu-addresses, so virtio_mmio_probe() sets a
64-bit DMA mask and coherent allocations in virtio_find_vqs() and
dcp_hfi_init() fall outside [0x84000000, 0x88000000), breaking DCP DMA.

> +			dma-coherent;
> +
> +			display-subsystem {
> +				compatible =3D "virtio,device34";
> +				iommus =3D <&apps_smmu 0x400 0x2>;

[Severity: High]
Does display-subsystem unintentionally inherit dma-coherent from its parent
dcp_virtio?

of_dma_is_coherent() walks up to dcp_virtio and marks dcp_subsystem_dev as
coherent, so dma_map_sgtable() in msm_gem.c:get_pages() skips CPU cache
cleaning after shmem zeroing for MSM_BO_WC buffers.

Since msm_gem_pgprot() maps MSM_BO_WC as writecombine and the display SMMU
omits IOMMU_CACHE, userspace can read stale DRAM via dumb buffers and later
cacheline evictions can corrupt framebuffers.  Adding dma-noncoherent to
display-subsystem would prevent this inheritance.

[Severity: High]
Does dcp_dsi_bridge_map_buffers() break cache coherency and risk IOVA
collisions when dual-mapping DCS buffers into display-subsystem's SMMU?

With dma-coherent on dcp_virtio, dcp_dsi_bridge_init() allocates cacheable
dcs_tx_buf and dcs_rx_buf, yet dcp_dsi_bridge_map_buffers() maps them into
display-subsystem's SMMU without IOMMU_CACHE while dcp_hfi_dcs_transfer()
uses plain memcpy(), risking stale DCS TX/RX data.

In addition, dcp_dsi_dual_map_buf() calls iommu_map_sgtable() directly at
dcs_tx_iova and dcs_rx_iova without reserving those ranges in kms->vm's
drm_mm allocator, so GEM framebuffer allocations can collide with live DCS
DMA IOVAs.

[Severity: Medium]
Does probing DCP call msm_kms_init() and pm_runtime_enable() twice?

dcp_virtio_probe() calls msm_kms_init() (and misses msm_kms_destroy() on
late probe errors) before dcp_kms_init() calls msm_kms_init() again on the
same dcp_kms->base, leaking kms->wq and the pending_timers kthread workers
on every boot.

Similarly, both dcp_subsystem_dev_init() and dcp_kms_init() call
pm_runtime_enable() on dcp_subsystem_dev->dev, triggering an unbalanced
pm_runtime_enable() warning and double pm_runtime_disable() on teardown.

[ ... ]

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
Should dcp: dcp-power be status =3D "disabled" in hawi.dtsi and enabled in
hawi-mtp.dts, as the commit message describes?

Leaving it enabled in the SoC dtsi with an empty dcp_intf1_out endpoint
violates qcom,dcp.yaml (which requires remote-endpoint) and causes
dcp_power_probe() to block up to 10 seconds waiting for IPCC power-notify
on boards without DCP firmware.

On boards with DCP firmware but no panel on dcp_dsi0,
dcp_dpu_kms_init_dsi_bridges() also adds dsi@0 to the DRM component match
list without checking remote-endpoint, stalling component binding.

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
Does dcp_dsi_bridge_init() leak the OF node reference on dsi_bridge->dcp_np
on error?

dcp_dsi_bridge_init() takes a reference via of_node_get(dcp_np), but the
err_unwind_dma path frees the DMA buffers and destroys the mutexes without
calling of_node_put(dsi_bridge->dcp_np).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D25
