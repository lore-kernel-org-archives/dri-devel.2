Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2251E606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=FIN6kR65
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82A5B10F13D;
	Fri, 18 Dec 2026 13:41:31 +0000 (UTC)
Received: from mout.web.de (mout.web.de [212.227.15.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB01610F13D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:41:24 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797601283; mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=web.de;
 s=s29768273:rsa-sha256:wBbzPEy8RtogzycgBK6C1RzRfnnL
 wpjRBFuN/DE5fpxT4JAaw5o5nJGJunKzq4Aw7C1dbEjNV2Y8NY+u0k9L8bYb0eY5CTshjCZy/gp
 gUGCVOgMyv6XZufrGqTwvCWvuE/TZUQgMNbSSzjCJ4lpsZzaH0fWsGFFwtlXpaEFCgGbr2zq2nI
 YLvnsCNm/GmLn2iRykoVCqqrT4eGgIadzoegb3wOoAFucaRRmJX7HoicmeUj+CddBBCwT0aCPCU
 DevZ24fTXBxMI3QzAI+UYX3i8rzydyBz1KKqZQwsJWMY9fF0mkWBA6m7YYG6LgezZxSGyVChV7a
 DVmnqgqu+6FxiA==;
Message-Instance: m=1; h=sha256: gYSsFO2NJBi1nZYlov+dCvIDRd7/whkhDkqM/iFoSRA=:
 aXK7jRImL13p+GF4LZrKtzoV/8r6brcQz7G8CUqqdSY=, sha512:
 3D7ySlOZsI/mNR+1mrx1Dpm1VfTKx8ytaJ0V1NWhTbpxTBJnn3ipOcPDD+iHHkHZKmPKl+Q7+NhtZf7e/RNoaA==:
 kPTQuj3cBSQ5Fzdmcql+Ay8ESwpuWOWRm35gSL71m5zGFblGLDTyQWX3PnH0L51XFYI3VXsg5vrX4Bd3c5tQBA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
 s=s29768273; t=1797601262; x=1798206062; i=markus.elfring@web.de;
 bh=EjrNenrJLZN/Requijgek6Zu0gjz/tSL30wzr0ukTDU=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=FIN6kR65uyi7/FHSfhkkMWR73x4b1kkXPZQJh/QlDy8BFO8xVpmtrHPhWR3p0gxJ
 HPjotQdtbEFpg+uei/e9YZqgxbXvB2Z/fdiitwyEQ4SktRoVHDOP8aYOlWIn8Q6Lx
 UHm82q+1mWBNGZiJePUjGWe9KeM/ITNKhufvAn8skwvYfCePO4X47nb7ZwKsdfTlG
 frImdVPN9bsTvu4vWp2II5YtgeTx38EeNASs69qn9OyA02UPYAasqRYoASUpJBFca
 horSnRs579TE3aNLm2QK4ak5+OlL0QEvjyB5egjeezWGKEggd5yGUhM+w3/qiXK1S
 keuEbAigBclG7q24Ag==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1Mm9VU-1y53Fe122a-00qmX1; Fri, 18
 Dec 2026 14:41:02 +0100
Message-ID: <1d8125ba-b76f-4961-a499-d6405388dd8d@web.de>
Date: Fri, 18 Dec 2026 14:41:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jialin Yang <zeshimengxin71453@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Srinivas Kandagatla <srini@kernel.org>
Cc: stable@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Jianping Li <jianping.li@oss.qualcomm.com>
References: <20261218-fastrpc-reusable-cma-v2-2-e7a1a8d46eef@gmail.com>
Subject: Re: [PATCH v2 2/2] misc: fastrpc: release unused remote heap on reboot
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261218-fastrpc-reusable-cma-v2-2-e7a1a8d46eef@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:C/XZaQorPrjTIOLtiVa+3Sx16+uuu4pMllitKQUgfcBe7IBMq1+
 yBngTIi8BDkdYm+5FrHtIoal0KXuE/hMT1lLgiSLWoHa9VYI4vf+9q7UKZQLsxpsZxqSIDJ
 RencVT500kr5RwuUTAZdc33TadWuS+f3neuy1Q/vjQJnhdkkuAv8H09rJLfTGLfAJT8oJdf
 c62COK4sXeAf9l7847nng==
UI-OutboundReport: notjunk:1;M01:P0:fSxhwIav3fM=;89xeTcIutM9WOUHrFBajQQ3HDvA
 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
 xZy5ArDuMZB0Mm1yZtOoGDnC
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
> +++ b/drivers/misc/fastrpc.c
=E2=80=A6
>  @@ -2676,6 +2688,29 @@ static void fastrpc_release_reserved_mem(struct =
fastrpc_channel_ctx *cctx,
>  			       DMA_ATTR_NO_KERNEL_MAPPING);
>  }
> =20
> +static int fastrpc_reboot_notify(struct notifier_block *nb,
> +				 unsigned long action, void *data)
> +{
=E2=80=A6
> +	spin_lock_irqsave(&cctx->lock, flags);
> +	rdev =3D cctx->rpdev ? &cctx->rpdev->dev : NULL;
> +	spin_unlock_irqrestore(&cctx->lock, flags);
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(spinlock_irqsave, &cctx->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h#=
L642-L645

Regards,
Markus
