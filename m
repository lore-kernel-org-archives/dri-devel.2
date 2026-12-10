Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3433D606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efDEZ+Rp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 966F7112AB5;
	Thu, 10 Dec 2026 13:43:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A7CF112AB5
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:43:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DA2B444744;
 Thu, 10 Dec 2026 13:43:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7341F00A04;
 Thu, 10 Dec 2026 13:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796910212;
 bh=uE3HbwNke/C3L/KWzyCDfsF5IlTfSmFI5RCJOIUvMRo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=efDEZ+RpvgcbiCVZkhZCoOvsz1QWRJvM+hlQPkYB2sWc50dCLt4bjzMJa3BhwcJJy
 3yewdb+v4VoUwn6SzGDNJD0bvm1AMJp3i5aEiiMim+DA9nun2GhzV4AzWU/lBkypJf
 CT/NnfFp1QfHMbHgpgsIi1QeqJjKepaqvhtIqn9j2LSRqdLFrTKAEz8zFnK3FF4t9u
 4d1F+5Fr85PAbzMGdC9mQ815y5WV51zU5hHWda52halZsxHBPYNzR9U9n+L9wD/Y+i
 4Znuoaefz6rAqPGG4pxkk1uwwR1Jxk1qnFg3c3vbEIApENmdSE0wgHndeHWeFrD5Sv
 h+4c8UpFMpkbA==
Message-ID: <sashiko-outbox-261181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:43:32 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] misc: fastrpc: dangling obuf in fastrpc_buf_alloc() causes
  double-free
- [Medium] arm64: dts: qcom: sdm845: unused fastrpc_mem and qcom,vmids
  remain on SLPI
- [Medium] misc: fastrpc: SECUREMAP bypasses SID window check on SDM845
  SLPI
--

commit 2476244afdf61f0f802a9cd9962d32400bb72d9a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks

This commit replaces the single untranslated SLPI FastRPC compute-cb@0
node on SDM845 with three SMMU-backed compute banks (compute-cb@1
through compute-cb@3) on streams 0x7a1-0x7a3.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/q=
com/sdm845.dtsi
> index 97897dd1ecf8b..f08ec998da3f8 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> @@ -3525,9 +3525,22 @@ fastrpc {
>  					#address-cells =3D <1>;
>  					#size-cells =3D <0>;
> =20
> -					compute-cb@0 {
> +					compute-cb@1 {
>  						compatible =3D "qcom,fastrpc-compute-cb";
> -						reg =3D <0>;
> +						reg =3D <1>;
> +						iommus =3D <&apps_smmu 0x7a1 0x0>;
> +					};
> +
> +					compute-cb@2 {
> +						compatible =3D "qcom,fastrpc-compute-cb";
> +						reg =3D <2>;
> +						iommus =3D <&apps_smmu 0x7a2 0x0>;
> +					};
> +
> +					compute-cb@3 {
> +						compatible =3D "qcom,fastrpc-compute-cb";
> +						reg =3D <3>;
> +						iommus =3D <&apps_smmu 0x7a3 0x0>;
>  					};
>  				};
>  			};

[Severity: Medium]
Should memory-region =3D <&fastrpc_mem>, qcom,vmids, and the unreferenced
fastrpc_mem reserved-memory node also be removed now that compute-cb@0 is
gone?

fastrpc_get_args() only uses the remote heap when sctx->sid =3D=3D 0, so
fastrpc_mem is unused with compute-cb@1..3.  fastrpc_init_reserved_mem()
still calls qcom_scm_assign_mem() on this 16 MiB reusable CMA pool at
probe, granting MSS_MSA, SSC_Q6, and ADSP_Q6 RWX access to OS memory.

Because fastrpc_init_reserved_mem() only saves remote_heap_size for
ADSP_DOMAIN_ID, fastrpc_rpmsg_remove() never restores the region to HLOS,
which also breaks SLPI FastRPC re-probe after subsystem restart.

[Severity: High]
With non-zero session IDs now enabled on SDM845 SLPI, can the
fastrpc_in_sid_window() failure path in fastrpc_buf_alloc() trigger a
use-after-free and double free of ctx->buf?

In commit "misc: fastrpc: Place SDM845 SLPI session buffers in their SID
window", fastrpc_buf_alloc() frees buf after __fastrpc_buf_alloc() has
already stored it in *obuf, without clearing *obuf:

drivers/misc/fastrpc.c:fastrpc_buf_alloc() {
	...
	ret =3D __fastrpc_buf_alloc(fl, dev, size, obuf);
	if (ret)
		return ret;

	buf =3D *obuf;

	if (fl->sctx && fl->sctx->sid &&
	    !fastrpc_in_sid_window(fl->cctx, fl->sctx, buf->dma_addr, buf->size)) {
		dev_err(dev, "buffer %pad outside session %d window\n",
			&buf->dma_addr, fl->sctx->sid);
		fastrpc_buf_free(buf);
		return -ENOMEM;
	}
	...
}

When fastrpc_get_args() passes &ctx->buf and the 4 GiB session IOVA
window is exhausted, fastrpc_internal_invoke() unwinds via
fastrpc_context_put() -> fastrpc_context_free(), which calls
fastrpc_buf_free(ctx->buf) on the dangling pointer.

Clearing *obuf before returning -ENOMEM, or assigning *obuf only after
the window check passes, avoids the double free.

[Severity: Medium]
Now that SDM845 SLPI uses translated SMMU streams 0x7a1-0x7a3, can a
FASTRPC_IOCTL_INVOKE call with FASTRPC_ATTR_SECUREMAP bypass the session
ID window check and pass a raw physical address to the SLPI?

In drivers/misc/fastrpc.c:fastrpc_map_attach(), FASTRPC_ATTR_SECUREMAP
sets map->dma_addr =3D sg_phys(map->table->sgl) and skips
fastrpc_in_sid_window().  Since SDM845 SLPI selects its stream from bits
32+, addresses below 4 GiB hit stream 0x7a0 and trigger a fatal fault.

Physical addresses in 0x100000000-0x3ffffffff instead hit translated
streams 0x7a1-0x7a3 as IOVAs, where they can fault or alias another
session's mapping.  Reaching the SLPI here depends on whether firmware
accepts duplicate QCOM_SCM_VMID_HLOS entries in qcom_scm_assign_mem().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-sdm845-slp=
i-v1-0-b6060bab638a@oss.qualcomm.com?part=3D2
