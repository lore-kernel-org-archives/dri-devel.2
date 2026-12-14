Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40039606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfEMxkjs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91FA710F8EA;
	Mon, 14 Dec 2026 17:28:54 +0000 (UTC)
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com
 [209.85.167.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99C5010F8DE
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:26:32 +0000 (UTC)
Received: by mail-lf1-f43.google.com with SMTP id
 2adb3069b0e04-5c3ab888421so321637e87.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:26:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269191; cv=none;
 d=google.com; s=arc-20260327;
 b=fuJgwxnb8kv9khbZjYOyhcgEAIffSdkWpRrhmrOO2qiL+KUdPdI6dgNn2Frl1IEGTU
 W/PDToBMeHhnq9t2u38vfQge1XxRwMWngUOw8GGWwvXMn+jbj2A+0UiYbrqDQSc6yeM3
 Heg9dM5k+QABgEfkgJA2pqtwQkvnKlYCEnhjPdA4ILBHt7wDNnn+HdTj1i9eQmDfgpQt
 cmGtfjGSn/qTToEf/SiJlRjVK91fEcjZb6UL5ZY2zyKf4WaPko/fEx3SycOTZ+hUFSQa
 qhQ5VCVwA9AgyuTSX9046uB1RG/ysuxT8sAAIqz3XUqchgQo4r2OCtTyraI8uahfc21U
 zEow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
 fh=KYQqKZHf6CqOlMa4wcsckmV24PNyMdc6Amz1WGPUroU=;
 b=NpzHyw8V0Fi0TxLBKAPn61yCwfXTqyfeOS8ddqOAxt8PwCvHSfEur3u0erzRET6l7H
 rPC6jbwlEfZAyF2PWO992OoyzDG1uJT5e8PbFQQ5M9CCWVeRFohoQHeanHv5NQ0EztJY
 OSI5wMRoEuzUOeh2U0Z0r5HyrgYvHCym6Ul65hfmY0LcHOk5eOPxvtOUwQPp7ROyQs9N
 aUIAfu0ElEQiQx1jh0T3q3FPZyPySv5XmWUm/LmfThW5olt2Rktr3U8GHUgh5ERRvy8a
 iau/aoWRnAuCSKvAvynURRtCCCvSLngg2Rtee3PmHaAmDIpLccnFURVrUqI05kQ/QqvJ
 ovyw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797269191; x=1797873991; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
 b=yfEMxkjsIC7u74nmp8+5acCqralmeRp5w6lOpkPgB3Ogr/pjI4nrvnMqDN5jZQ2Web
 AWKmp+wD9UGcOpyXetW5icjHePrj8adG6o39H5uWfh7KNRSG2q5fR6EujQIpD00LGvio
 3fcsvQjbJdPMDFY4JLpLY6tn3OMjSQVp0mHtbeK7YhsdeEGGM2HvzuEBfh5WaaK44wnN
 Eli8hKomsGJAEN2wTn3S4JQLoTz56XDthdQ4v5PZU+szFob1jmOZ9azIb3e5m0L0YYcq
 HsPZIDB1oHiqiK2TF5RhGeSJLhE6GZY1QrkTOsF8HQycMHkYRK0tP0ZRwHlMjPbr9DvN
 bTLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797269191; x=1797873991;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
 b=t9L1NE9peuRtz5PiGoNrnQez/eakLJs12hbSOldjS+jyBxKhsZfWbaSaY8PO3RscYt
 33cLnMZJMKWUjllTJ1guWzCwuxfIv59i5hkA4tU3Zu/NkJHVbFu95BDIsCdVpMFJ/1L/
 xMLHPa5zwbQNQJ4M/rz0wnTkZTU5UStyTXwfUMqQaPdTwvND+st471uHYpLgVRLAk8f+
 ROYbp+z1Uhaqaa0wiaBPqXuJjjAr3fLLhvUvhOF3bJbw2H8n27fpZqoLcURl9cz/MyEU
 afcLaA30+1tVG3Ra4ulHshceBR5bloKw+1rACLGNTgPkAKzDgQMEksS9KLo32rguiW8Z
 ipCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHzxmKutyATmVrAzQcbP/N0LoQ0r9+EMcZIVbN0rDdM/9whohlZifqgv061bCsd/MlGKtQR/z36YTg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHyS0tEbH/x1CZWL0xgNq+CVFW99P+DPe0pvKLV9J4iYAg6nR8d
 rHqv5OKx9pCFYG6Qw6dhwPiWmWmbEljH7L8hVmeGQWa5JQcLDAXCCv7d5/Lcykxq2eNfGhPM/MC
 nXNqDi5EAlS4PgxFHlExH+A55a3wGl50=
X-Gm-Gg: AZFdTZfa+OX6BgmF4ZzB4cBmVxX4pjsdNEA+c8hJnWKtYbtdWexYEmu5+x34AXgAk+V
 TQt5/NmADSERwXGRthBMiIIZglvRUBKanQYanT06TpxGZAfaPP/wRe92rWb5idfKHR9rr2jny7W
 db6HaH8zMwYOMDlW7rP+NNVJQAHXeg45daXWnnrBMYhgFNCOMb5A+DAjb9KvCzrz+QxScgg36Qn
 zuwkiDxBUnRz0Q3LvPBgqmLcMKCm7BhlzdqUIsTxTaGwEf4B/ouP1TUoEJ/8fxU3BWDZB5wIEBG
 z+kB4oJ+2ef6ousTxSBJKx0BdwVqGH/KN3nYF0nMfAUBG7zGvcHbd/lhuYNkLl8JH1946S8yw8e
 6riTMbYDhfrpu2GS2pASZNR0wCIhROlVucT2c+l7jp6C1JeDnasevTCB/AYBBVjpnvnGO7Q9UaU
 8YwWqxktoMPFb4FGbe4XXXDYVLeP0TpaXcG2Gh3MVigPex3iX1s67zDER3A+Vflvut62hmkjc1U
 +TCEHqf3DkQTRTPoYyjfgCX0DZFnJtLkfAcnaskDJXDuqAh65LTei4yM498YHLjjfpL+ng=
X-Received: by 2002:a05:6512:3e14:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c512836a2fmr2721936e87.6.1797269190768; Mon, 14 Dec 2026
 09:26:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <ayAYwfckVFsvoKCT@sirena.org.uk>
In-Reply-To: <ayAYwfckVFsvoKCT@sirena.org.uk>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 18:26:18 +0100
X-Gm-Features: Aa3M54oFJNP7Xvz39f6IkTCz0mF7nG5GDq_crNvTcMDyOTO7MbwpbO2QNGXKadA
Message-ID: <CANiq72mAH+42h3g04i-YKv3RNhPz0y85DN9rj_vw_YqHOdQ8xA@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the rust tree
To: Mark Brown <broonie@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>, 
 DRI <dri-devel@lists.freedesktop.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 5:26=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> I fixed it up (see below) and can carry the fix as necessary. This

Looks good, thanks!

Cheers,
Miguel
