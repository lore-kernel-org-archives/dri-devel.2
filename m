Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57714606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCd2TgEL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF6A510FC24;
	Tue, 22 Dec 2026 18:56:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7696410FC26
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:56:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EEA6660CB8;
 Tue, 22 Dec 2026 18:56:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9227D1F000D9;
 Tue, 22 Dec 2026 18:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965780;
 bh=gPR5Squ+KcrWwthbanzOfjnWsT129E/D/KbTUljXXGg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KCd2TgEL4n+21kKTcOMEd9NCIfLetEe+8yqQXwsd62xSgW5l0s1yMwhljdXOHoPwS
 smxsl5af5OXMrau160ImZue7C6Y91oQTE4TF+kuZwxm3nRpy9nTR38KfMLPxyvNLhD
 4cRV5RpWP/I/BDmQbmUi2keMj6joQz9xRAmn1H0Y3ESlBjvQBn6pDidD6XxPodWEaA
 Ioq2tNRMy5Du6JjntiB9cWjweWcW2OLcCH/aMWuyDxWV3UGTWV3z37vyStbWGos2Q4
 r9tDrocsHFFeHIrpzLafD+Da2Y4MnQb56EF6ogK5HZFAH3/xQldtFySz2VwsuKPEFw
 XzLq3/11GObAw==
Message-ID: <sashiko-outbox-284856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/dp: Reject SMBus block reads on the DP and MST
 I2C adapters
To: =?utf-8?b?RXJlbiDDlnplbg==?= <erenozen@protonmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-dp-i2c-10bit-v1-3-f08a46b7f6ee@protonmail.com>
References: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com>
 <20261222-dp-i2c-10bit-v1-3-f08a46b7f6ee@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:56:20 +0000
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

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] drm/dp: I2C transaction left open on error in drm_dp_i2c_xfer()
  [1]
--

commit 52644d379972252bd380e3b1c5bec05bc4b8fa0a
Author: Eren =C3=96zen <erenozen@protonmail.com>

drm/dp: Reject SMBus block reads on the DP and MST I2C adapters

This commit stops advertising I2C_FUNC_SMBUS_READ_BLOCK_DATA and
I2C_FUNC_SMBUS_BLOCK_PROC_CALL on the DP AUX and MST I2C adapters, and
rejects I2C_M_RECV_LEN messages with -EOPNOTSUPP in drm_dp_i2c_xfer()
and drm_dp_mst_i2c_xfer().

> diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/di=
splay/drm_dp_helper.c
> index e7047cc6c9a12..84b5fbb9315ee 100644
> --- a/drivers/gpu/drm/display/drm_dp_helper.c
> +++ b/drivers/gpu/drm/display/drm_dp_helper.c

[ ... ]

> @@ -2159,6 +2157,8 @@ static int drm_dp_i2c_xfer(struct i2c_adapter *adap=
ter, struct i2c_msg *msgs,
>  	for (i =3D 0; i < num; i++) {
>  		if ((msgs[i].flags & I2C_M_TEN) || msgs[i].addr > 0x7f)
>  			return -EINVAL;
> +		if (msgs[i].flags & I2C_M_RECV_LEN)
> +			return -EOPNOTSUPP;
>  	}
> =20
>  	dp_aux_i2c_transfer_size =3D clamp(dp_aux_i2c_transfer_size, 1, DP_AUX_=
MAX_PAYLOAD_BYTES);

[Severity: High]
This problem wasn't introduced by this patch, but can drm_dp_i2c_xfer()
leave an I2C transaction open [1] when aux->no_zero_sized is true
and a transfer error occurs mid-message?

When aux->no_zero_sized is set, the closing zero-sized stop packet is
skipped and DP_AUX_I2C_MOT is only cleared on the final data chunk:

drivers/gpu/drm/display/drm_dp_helper.c:drm_dp_i2c_xfer() {
    ...
		for (j =3D 0; j < msgs[i].len; j +=3D msg.size) {
			...
			if (j + msg.size =3D=3D msgs[i].len && aux->no_zero_sized)
				msg.request &=3D ~DP_AUX_I2C_MOT;
			err =3D drm_dp_i2c_drain_msg(aux, &msg);
			...
			if (err < 0)
				break;
			transfer_size =3D err;
		}
    ...
	if (!aux->no_zero_sized) {
		msg.request &=3D ~DP_AUX_I2C_MOT;
		msg.buffer =3D NULL;
		msg.size =3D 0;
		(void)drm_dp_i2c_do_msg(aux, &msg);
	}
	return err;
}

If drm_dp_i2c_drain_msg() fails before that final chunk, the loop breaks
early with DP_AUX_I2C_MOT still asserted and no stop packet is sent.
That leaves the DP receiver in a middle-of-transaction state and hangs
subsequent I2C/DDC transfers to the monitor.

[1] https://sashiko.dev/#/bug/linux-f6762212-f6dc-481e-886d-c76ee54de2a0

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-dp-i2c-10b=
it-v1-0-f08a46b7f6ee@protonmail.com?part=3D3
