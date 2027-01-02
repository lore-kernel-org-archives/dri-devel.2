Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62211606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 17:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0hutVM2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B007610E51B;
	Sat,  2 Jan 2027 17:35:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B977A10EED6
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 17:35:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 832D4438FD;
 Sat,  2 Jan 2027 17:35:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5453D1F000C4;
 Sat,  2 Jan 2027 17:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798911345;
 bh=CTXQdCSL7wWNBOjtdzE29PqdJ8JP7n2B04TMzBMRqyA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=N0hutVM2M/oaNHeRumzzImvpUpXrSBq4fHaBrCcwwQxWw685BOQNiUUa6QZdbNYe8
 jtCR2pPuDcv3SNdwTGVHtTMU6WSsxBiN94eBjFnw1cfj+vY99yZdoJM20/4fvYzM+U
 g0ghl88IXLQb6qdUCwBxbRClc6xe3EgxUucUVwwCSNsSLcZ3ndaUhrXcx5xGWG2ri0
 rAqRvT431DmN6IThELKDQQEq1tGPxIKBtEtfcmVLTtY4HWBb5vZe3zmfj4knhkaRfh
 m89WuFAwyrbbSFLY1Mgc6dtZ/CUFPWKIAdo6IHHyx0HXlVyx4sUQ++kKBNm+xEyVC6
 eol8IxmsGVIQw==
Message-ID: <sashiko-outbox-295674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/amdxdna: Reload the firmware if the SMU refuses
 to power off the NPU
To: "Andrei Rusu de Castro" <arc@empyreal.works>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270102-amdxdna-reload-refused-poweroff-9db6623c@empyreal.works>
References: <20270102-amdxdna-reload-refused-poweroff-9db6623c@empyreal.works>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 17:35:44 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/amdxdna: aie_smu_init() conflates SMU and MMIO errors
  with refused off
- [Medium] accel/amdxdna: stale AIE4 mailbox_info.valid in
  aie4_fw_is_alive() on reload
--

commit e2b931b046557d06a81d82e1b6ebf6974d4e40c1
Author: Andrei Rusu de Castro <arc@empyreal.works>

accel/amdxdna: Reload the firmware if the SMU refuses to power off the NPU

This patch changes aie_smu_init() to treat an -EINVAL response from
AIE_SMU_POWER_OFF as a refused power-off rather than a fatal error,
skipping AIE_SMU_POWER_ON so the caller can reload the firmware via PSP.

Link: https://lore.kernel.org/all/20261125-amdxdna-tdr-dev-lock-report-3b8e=
51c2@empyreal.works/

> diff --git a/drivers/accel/amdxdna/aie_smu.c b/drivers/accel/amdxdna/aie_=
smu.c
> index 36a5cf88aea75..3bd2239f2c91c 100644
> --- a/drivers/accel/amdxdna/aie_smu.c
> +++ b/drivers/accel/amdxdna/aie_smu.c
> @@ -74,11 +74,16 @@ int aie_smu_init(struct smu_device *smu)
>  {
>  	int ret;
> =20
> -	/*
> -	 * Failing to set power off indicates an unrecoverable hardware or
> -	 * firmware error.
> -	 */
>  	ret =3D aie_smu_exec(smu, AIE_SMU_POWER_OFF, 0, NULL);
> +	if (ret =3D=3D -EINVAL) {

[Severity: Medium]
Can matching every -EINVAL from aie_smu_exec() misclassify MMIO faults or
other SMU errors as a refused power-off?

aie_smu_exec() maps any non-zero SMU_RESP_REG value other than
SMU_RESULT_OK to -EINVAL.  When smu->intr_enabled is false (NPU4/5/6 and
AIE4), a 0xFFFFFFFF MMIO read ends readx_poll_timeout() immediately, so
aie_smu_init() logs "Power off refused" and returns 0 instead of failing.

Other SMU responses such as busy (0xFC), bad prerequisite (0xFD), or
unknown command (0xFE) also collapse to -EINVAL.  If the NPU is actually
powered off when one of those happens, skipping AIE_SMU_POWER_ON leaves
the NPU unpowered when aie_psp_start() runs.

Checking the actual SMU response in aie_smu_exec() (rejecting 0xFFFFFFFF
as an I/O error and distinguishing 0xFF from other error codes) would
avoid conflating these cases.

> +		/*
> +		 * The SMU refuses to power off the NPU while its firmware is
> +		 * stuck. The NPU is still powered then, and the PSP restarts
> +		 * it when the caller loads the firmware again.
> +		 */
> +		drm_warn(smu->ddev, "Power off refused, reloading the firmware");
> +		return 0;
> +	}

[Severity: Medium]
Does skipping the power cycle here leave mailbox_info.valid stale in SRAM
on AIE4?

aie_smu_init() is shared with AIE4 via aie4_fw_start().  Unlike AIE2,
where aie2_get_mgmt_chann_info() clears FW_ALIVE_OFF to 0 in SRAM after
reading it, nothing in the AIE4 driver clears mailbox_info.valid.

If AIE_SMU_POWER_OFF is refused after an AIE4 hang, SRAM stays powered
with mailbox_info.valid =3D=3D 0x1 from the hung firmware.  After
aie_psp_start(), aie4_mailbox_init() -> aie4_fw_is_alive() can read that
stale 0x1 and race with the reloaded firmware initializing the mailbox.

Clearing mailbox_info.valid before aie_psp_start() (or after reading it,
as AIE2 does for FW_ALIVE_OFF) would avoid the stale handshake.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-amdxdna-re=
load-refused-poweroff-9db6623c@empyreal.works?part=3D1
