Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4842606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=j3yHqdIW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A7B810E0A0;
	Mon,  7 Dec 2026 07:42:47 +0000 (UTC)
Received: from mout.web.de (mout.web.de [212.227.17.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1544410E0A0
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:42:39 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796629358; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=web.de;
 s=s29768273:rsa-sha256:OSXjPE7TQAnFGW8z5G+QGcHP8pZy
 ZGNPJtx/M7X+CIi47yKPqgWux+uYiCm/7b1VLvbmNSEBC8hWI5RNlRUhbHsNAT/J1mZjfPwJZtx
 csi+e03Jx5raKb+2suzeSb/NhT4O+0xEtJAQk0jvRHMUN/ok6Q7ANL2PULSnq3JLDj+tjqRJ2TR
 +z2ItUaLgZnrMDvAmmeabefCuxU4auLqrvsOn+gujOclL4oxJ2VMwjsCpYG7Nl+sTC1tYLRiren
 zQg1gPx7TGUtuwNMeeq+EL+0K2dTa3e6z/OrX3P9Jwbmb15s+hGcdXNJiitSU8xBqg0Y6uKoSa+
 XjbATfwAbBS4xw==;
Message-Instance: m=1; h=sha256: 3nGFFbNs0unqtu83pukD/kUQdVqZf4TWpBCLx0P1Aus=:
 vp5JaOt96bGJ6oYMDzeDCl5+emEtkrsATN9vPbiqM+A=, sha512:
 bgq8rbe0kvupOlj4pVSfDTlvKVuoBF6wsYoYgdWbOalf9jh0Tb9MyLy7XalxGkbVVl59Nu9yjVCUlNM6JK5IjA==:
 VHdoO0IlbcWdLfFzks+xeWKEtXuvGUrqC4rRyYAzQ1LwbUKMq8NiwjqaIRnBcP2SeAsoUO3j8pZs6Iu6xYvgUQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1796629328; x=1797234128; i=markus.elfring@web.de;
 bh=bKKZcXlkJ6IPxEn608je6PxqgQIPnXZV65nEQTb/gYo=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=j3yHqdIWbSKoLrFxWm0yZlAwV/vqAr6CbtHRhsI7W9okcJcJ/RaE16Up4hn/3t8t
 9GTQ7+6INY4l/Re9arD76YoyiNm2iB6ezZ+PCDuUVdExGsEh/lrImD76nmtAkvOWX
 RjWZ7Zs4LhO+QKX0uuSSgSBZ0DpQXDEl4YXvBlMMEeG3kQHLpU3oVK6EsKJU7L3w5
 PiskkQr3Vh6wUG4AkNcmqsGz9G0QOu6BfQTrm+xsb9UOywDdYh8xM4cyOUBTRGxh/
 jVaKymyGEqbRUuNbuMkA0OWli2cINo8QL7avgg07JPpGi2Ev1NIXYavlvNtnydb8i
 GCtwZkIfzKJ86xB3lw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Mtgyj-1ySAmN1pjb-0183wN; Mon, 07
 Dec 2026 08:42:08 +0100
Message-ID: <d04d60bc-43b4-4245-9d8f-14fd8998da6c@web.de>
Date: Mon, 7 Dec 2026 08:42:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>,
 dri-devel@lists.freedesktop.org, David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: LKML <linux-kernel@vger.kernel.org>
References: <20261206-fl2000-upstream-v3-3-b5988e9788c7@gmail.com>
Subject: Re: [PATCH v3 3/4] drm/fl2000: Add frame streaming
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261206-fl2000-upstream-v3-3-b5988e9788c7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:VWUU0LIJ6iumDGg7kA9TvZ41QFrk962HYZBtoEzhw1iEnQVBX8G
 OMkpdk0oQle32J6DkQq7zeV13xolwHEXJ73SN+arZp3dY5l4caxRfnRr2m2tCW3NHvOSlwp
 JFXVHtV0WVYqLXDIOUkrcFtsDynX9N54yBgTMj70ML44wHgw0uJfnajVUhCKWqe7mRnSSy/
 0dVVEH9qvnYbioHVYNnSQ==
UI-OutboundReport: notjunk:1;M01:P0:rr8I3YCNaN8=;K10m2UrEcPTxsKBt2SVdeXmXjT3
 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
 1COAlv8sWR8ivzorhnyG8=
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/drivers/gpu/drm/fl2000/fl2000_streaming.c
> @@ -0,0 +1,814 @@
=E2=80=A6
> +static void fl2000_stream_data_completion(struct urb *urb)
> +{
=E2=80=A6
> +	spin_lock_irqsave(&stream->list_lock, flags);
> +	list_move_tail(&cur_sb->list, &stream->render_list);
> +	spin_unlock_irqrestore(&stream->list_lock, flags);
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(spinlock_irqsave, &stream->list_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/cleanup.h#L=
325-L328

Regards,
Markus
