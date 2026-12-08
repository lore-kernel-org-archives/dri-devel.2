Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92C9606A33E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUkF22Y/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CDBD10E5E2;
	Tue,  8 Dec 2026 12:13:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6F4010E5E2
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:13:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AB99A60AAB;
 Tue,  8 Dec 2026 12:13:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520991F00936;
 Tue,  8 Dec 2026 12:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796731981;
 bh=mJBv1WCjUJU24YRuRVhQG1/op5ho4DHS5IMS7/Qztvg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cUkF22Y/fnwvJUIkW5FFnxJxDrc9KPIm79OFj+ABSAovOdbwR+wbd//HUCufRYUgV
 Fmr//EdVTzRYA/uAKijUmAqcBSOxnoPJfKZmdMSS5pLxgRE+vADqsNlULE01dwfx/B
 96O3IrC3ykvA7PjkTZhzzfl8Rr8nmG0W23pEHzLccYQuyZtKb81qS3VuaINcMuRPdW
 Y2R/L/B6kydSFwbNWDuMqZ/Kp3qHJtCsQB0+PJU/s4u8bhDgZJZ47J0TCMa90LQ8We
 Thchz2F77Zeuz3khejkB/p4BVQPtQeykirMW6YMIdU2U1u2tGjwG8iEvvAHZYYZqtD
 hFPF1cp3+dRwQ==
Message-ID: <sashiko-outbox-256417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/qaic: check user_msg before dereferencing
To: "Alexey V. Vissarionov" <gremlin@altlinux.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208120045.GA5393@altlinux.org>
References: <20261208120045.GA5393@altlinux.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:13:00 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] accel/qaic: decode_message() NULL user_msg check breaks
  orphaned DBC release
--

commit c3239529b1b967ef31b94a50f057cd364fb2df0b
Author: Alexey V. Vissarionov <gremlin@altlinux.org>

accel/qaic: check user_msg before dereferencing

This commit changes decode_message() to return -EINVAL when user_msg is
NULL instead of guarding the user_msg field initializations with
if (user_msg).

> diff --git a/drivers/accel/qaic/qaic_control.c b/drivers/accel/qaic/qaic_=
control.c
> index 2ccc55486aac0..b40c047ec165d 100644
> --- a/drivers/accel/qaic/qaic_control.c
> +++ b/drivers/accel/qaic/qaic_control.c
> @@ -977,10 +977,11 @@ static int decode_message(struct qaic_device *qdev,=
 struct manage_msg *user_msg,
>  	    msg_hdr_len > QAIC_MANAGE_MAX_MSG_LENGTH)
>  		return -EINVAL;
> =20
> -	if (user_msg) {
> -		user_msg->len =3D 0;
> -		user_msg->count =3D msg_hdr_count;
> -	}
> +	if (!user_msg)
> +		return -EINVAL;
> +
> +	user_msg->len =3D 0;
> +	user_msg->count =3D msg_hdr_count;

[Severity: High]
Does this break orphaned DBC deactivation in resp_worker()?

resp_worker() intentionally calls decode_message() with a NULL user_msg
and orphaned_deactivate set to true, discarding the return value.  In
that mode, only QAIC_TRANS_DEACTIVATE_FROM_DEV is processed, so
decode_status() cannot run and decode_deactivate() never uses user_msg.

Returning -EINVAL here silently drops orphaned deactivate responses
without running release_dbc().  Since encode_deactivate() already cleared
dbc->usr so qaic_postclose() will not reclaim it, the DBC DMA buffer is
leaked and later activations on that DBC hang in save_dbc_buf().

If a NULL check is wanted for non-orphaned callers, checking
!orphaned_deactivate && !user_msg while keeping the if (user_msg) guard
would preserve resp_worker() cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120045.GA53=
93@altlinux.org?part=3D1
