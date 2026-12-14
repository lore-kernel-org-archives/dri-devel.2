Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E01606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Nbe74IMl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 151A010E27E;
	Mon, 14 Dec 2026 22:42:25 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20B3B10E27E
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:42:18 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797288137; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:t+A8XH2lLkiuHHF69dgNyKAYOWuL
 e4kCG/iuQFehTZIMzXnDgs99sGUgV4FpTTPhKPHysKTKL4oIs7QvMTwPgcJhnkkB55sp9K7uep/
 91aNnWcy+WFv30iyw+MHD20EZqVVBoE94Z7San2YZ8934Y5KvGs5EC3Oz+jdkKspvL0HZU/eUHM
 TzV6EKbtDV39cgw/qLWcfGeaFQS7PtthbGhAJzcI8mup2CplsNP50wL3emXs1pHJFQnMdbSB7cr
 rvbSjvnoJ9Gogt2JOLs5UZvyZOFjoVDr04M1XXO8euSkJcTELqocshnqKVHEYOePCIe0QTEQG1F
 jJj/FGUDCQLJlA==;
Message-Instance: m=1; h=sha256: 77AYeV9PP4wmwFznl3/HntBWjGbipWeqiO416cWH1cI=:
 BR6E5siVBZLXBQIkOMnGuNtyg94q32GqtchKjiy1Ut0=, sha512:
 gdhHVqByag39ZE40Z9pr4hP2vZUerdpND3FgeMQwn2Tv2KjD3SnxNl+P50VX3aIL12KB/OIbZLBmAipUNlncow==:
 H9qdmlnLX12ZYVjANtaUfvBKLvYpdnFBG/hMUJyaaw3ljC23oteuPXTWG2xyrAB+fpv0QLYf7jr/mrGPX+Yqjg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797288137; x=1797892937; i=deller@gmx.de;
 bh=03w8lqUh+t43mPSW2FZvDALQIoNS6FAn8onbFGe6GYc=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Nbe74IMlhpssovoPyh+HkoKIWzsM+coDb1vaUVFNroLIRPBFyQ3fJgV7YoZHdgdn
 Dj0dl1rgsU/Hbm92s3LVEVoO8klzTwZNG7VYkmQqDAh1l+e36t09n+RgM+Xa79F36
 DIJmqUf6F9R57nc/NAeZBclpRbVwIoEgvDEwG1h5bcwZhSe5jw0oKGug/OvUMX/rY
 ozth6PgTybMTNhDAZa9kLCr3gDXLAvWQ6GeGYHEMK92Bw8oUeZn3lv2SEfBUclmEP
 lOygFho2gRALWyNADZzYBlLyT+qGZ6SgCPwIEYT33cZlJnEWyVaEOmG/KXTCVga5S
 9HehYXVj/B86gmc+3Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N7zBb-1yQTjG1lY3-014yhV; Mon, 14
 Dec 2026 23:42:17 +0100
Message-ID: <05496eb1-00a5-4407-9b64-2216375761a5@gmx.de>
Date: Mon, 14 Dec 2026 23:42:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: cirrusfb: Release resources on the last
 framebuffer reference
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
References: <20261214070122.51492-3-23159100078@stu.xidian.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261214070122.51492-3-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Kf8tFiJbndNsKY5Vs9DMeY23w2vMIOsnKd4ikG8utt9AZBdbAfZ
 SyyI0br4sFI26niA/tMd/yYJr7qeXHa3xmaeFtUQypSqvWWI4Xl1gKumlQql9DlhwB++hQI
 NyD/QkVnzbAiPQE+NJMLC3vWTOubGbZKHFMnnCjj/kCWTxGFvren+cukVXCwYMUDSiXVcz8
 M2zMthtM78NYloqJzIRpQ==
UI-OutboundReport: notjunk:1;M01:P0:06iVmA7TE0k=;3y/AQqi5zIuPl3Er7pWOaDgK9hJ
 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
 lgW4EBFW990w0nBSOnkD11f22B3MDa9DO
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 08:01, Shuo Qin wrote:
> An open file can keep fb_info alive past unregister_framebuffer().
> Releasing it in cirrusfb_cleanup() triggers the reference count warning
> and drops resources that the remaining users can still access.
>=20
> Move the colormap, mappings and framebuffer cleanup to fb_destroy and
> keep the parent device alive until then. Track the VGA port reservation
> per device so a delayed cleanup only releases its own ports. Unmap the
> Laguna register window when present and balance PCI enablement on both
> failure and final cleanup.
>=20
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
> ---
>   drivers/video/fbdev/cirrusfb.c | 35 +++++++++++++++++++++++-----------
>   1 file changed, 24 insertions(+), 11 deletions(-)
applied.
Thanks!
Helge
