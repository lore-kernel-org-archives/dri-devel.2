Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F32606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 18:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iioJpmfn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D42C710E386;
	Sat,  2 Jan 2027 18:15:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BEDA10E386
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 18:15:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB13660A01;
 Sat,  2 Jan 2027 18:15:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E4841F000CA;
 Sat,  2 Jan 2027 18:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798913715;
 bh=KAxFAeWLN+STJLBbr+ZfL3ucn2X34PFI+xo785dHC3E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iioJpmfn3TWgwHyBCx08EQZaaujF8pXoS0yU86ra4UHaxx4sXk4RtP3lKrlGOUuu/
 j/C1nj/qsY6k8JKX1haIemXnsyC4phYdIkpLvxuJoYGXc0wvpBqJPoXxKH/kIu6tRo
 HFQ7PYzW+bOH63maFkx0t7bH9hl5clc35mi30mdeA+v+TAD+GeZdJL1H4N/vvsprDo
 O11ZD2+TJnK0+a+l5PNV0XXpsbBUrfAvFP6JFAPCjFWjtB+4QJ0wGki51iq8qirAcC
 D5knP2CXdSGozcjOZfydwmk6IeBeWHO1nDGPc2/Er2ySdVBOk3m+T/5M8D/ACoJRcL
 RhZWN0JsyzN1w==
Message-ID: <sashiko-outbox-295728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] accel/amdxdna: Reload the firmware if the SMU
 refuses to power off the NPU
To: "Andrei Rusu de Castro" <arc@empyreal.works>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270102-amdxdna-reload-refused-poweroff-v2-18445053@empyreal.works>
References: <20270102-amdxdna-reload-refused-poweroff-9db6623c@empyreal.works>
 <20270102-amdxdna-reload-refused-poweroff-v2-18445053@empyreal.works>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 18:15:15 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/amdxdna: stale FW_ALIVE_OFF not cleared before reload
  in aie2_hw_start()
--

commit df9f38bb9c1bc0c3d5175f573ee11659180bbc6a
Author: Andrei Rusu de Castro <arc@empyreal.works>

accel/amdxdna: Reload the firmware if the SMU refuses to power off the NPU

This commit updates aie_smu_init() to return -EBUSY when AIE_SMU_POWER_OFF
fails with SMU_RESULT_FAILED, and updates aie2_hw_start() to continue and
reload the firmware via aie_psp_start() instead of failing device start.

Link: https://lore.kernel.org/all/20261125-amdxdna-tdr-dev-lock-report-3b8e=
51c2@empyreal.works/

> diff --git a/drivers/accel/amdxdna/aie2_pci.c b/drivers/accel/amdxdna/aie=
2_pci.c
> index 6c1bed08f34a9..a27bf65a84e6d 100644
> --- a/drivers/accel/amdxdna/aie2_pci.c
> +++ b/drivers/accel/amdxdna/aie2_pci.c
> @@ -363,7 +363,13 @@ static int aie2_hw_start(struct amdxdna_dev *xdna)
>  	}
> =20
>  	ret =3D aie_smu_init(ndev->aie.smu_hdl);
> -	if (ret) {
> +	if (ret =3D=3D -EBUSY) {
> +		/*
> +		 * The SMU refuses to power off the NPU while its firmware is
> +		 * stuck. Loading the firmware again below restarts it.
> +		 */
> +		XDNA_WARN(xdna, "Power off refused, reloading the firmware");
> +	} else if (ret) {
>  		XDNA_ERR(xdna, "failed to init smu, ret %d", ret);
>  		goto free_channel;
>  	}

[Severity: Medium]
Should FW_ALIVE_OFF in SRAM be cleared before calling aie_psp_start() on the
-EBUSY path?

Because the NPU was not power-cycled, SRAM keeps its prior contents.
aie2_get_mgmt_chann_info() polls SRAM_GET_ADDR(ndev, FW_ALIVE_OFF) for any
non-zero value and only clears it at the done label, not when a prior start
timed out and returned -ETIME.

If firmware wrote FW_ALIVE_OFF after such a timeout,
aie2_get_mgmt_chann_info() will consume that stale value instead of waiting
for the reloaded firmware to boot, racing with firmware bring-up in
aie2_mgmt_fw_init() and failing recovery.

Writing zero to SRAM_GET_ADDR(ndev, FW_ALIVE_OFF) on the -EBUSY path before
aie_psp_start() prevents reading a stale handshake.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-amdxdna-re=
load-refused-poweroff-v2-18445053@empyreal.works?part=3D1
