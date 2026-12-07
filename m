Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEC0606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=0sUoxxhI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A135C10F1BB;
	Mon,  7 Dec 2026 10:27:10 +0000 (UTC)
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.134])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E983910F1BB
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:27:04 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796639223;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:n2Jcj3TdqiK7f8BWtiQskhmdWbSL
 bJM8tp8mQA52uATksCuDBi1OmwVuKDayYIeN1sZpyPy2GX+DNR+JxmlfTEMf3IQsz5lQdcHCgYe
 GPZTkeAklM/EFim2n63O7nG4gwHawuvVEDGq3FpZHjLJknYMU8ejx4/ovhKAup4KwBSpOcNIU+T
 hV5TkAdjIHGLWuBeyhuszWnoDVP7lZXhK5srBEw5PHfpVLIVUvrwx4q6U/RTzOz/ReX6ci9fF7N
 jup9A9egsGiozHLn27c/n7shcMu41BThV5S+P7VHpRo2qhEYZv/lQYxXBMgTvUOz+wgUAZNiJ0c
 u/aioMDS9urP+w==;
Message-Instance: m=1; h=sha256: UUFmdztvolza86kSwKrw6Mf85Tw6oe7MZ8CSPx0+0LY=:
 CtQKRZvn27XXn3hfMcpaMPTSTQp/FdOACbXcEkPQEyA=, sha512:
 dM0QCjzRvAit4TIvXvpU8/L53YBbcIQnYxPZ74rG758CKmXTg83EFT7k7N4u4Ljh2rN4lkH37naToTSX+7mwKw==:
 ZJuaBEmrr6itgd4hWY/QDZmGEAfcfcN87aY7b+iehu+iYnxItF7aM4V2tIsMRS27fDoIPwhZsQrBs3F7CHNKsg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oldschoolsolutions.biz; s=s1-ionos; t=1796639209; x=1797244009;
 i=jens.glathe@oldschoolsolutions.biz;
 bh=CtQKRZvn27XXn3hfMcpaMPTSTQp/FdOACbXcEkPQEyA=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=0sUoxxhId6gCVWV58lMnJdf+FhlQIn2Ae9jr6OxgHpIUbVzIUDy4fe5mmzphTxn3
 PfvXdDwLg5XnQ78pUxjcOBt6/V48CysQacWnspV6z6CavG+8ncD3QOAvRyy9Zh+81
 6bjiJpAizvR0od+uzCdh/lUXwn0MY6/T7/uctD4Et1gHcArhH6SX4WTO/hDu2+li8
 oDWxik531eGr0n1kt3QZ+8YEpT3uOYpyBdL6zTXemGoLRCbIzmurwmZTeNn1JHQGq
 a5Ojjk6O/ZnPi1HN+/T0DYh9I5vWwjRFbHY4vruawvq8uWcAKe1qyC9NKVk2YEPsl
 WQFiO1bHO4dYp14H6A==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue009
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1Mgek8-1y6Hqe3Hh6-00qDgW; Mon, 07
 Dec 2026 11:26:48 +0100
Message-ID: <fa6ba3a9-d780-4ee9-b388-3b7a4e879903@oldschoolsolutions.biz>
Date: Mon, 7 Dec 2026 11:26:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: write the Qualcomm source OUI before eDP link
 bring-up
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
 <a1d80aa2-aba0-494b-b506-5adda8b9a254@oss.qualcomm.com>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <a1d80aa2-aba0-494b-b506-5adda8b9a254@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:TU0I3rd0QyfolYJMN1Npp2DMh835BwAnRFskNAdyKLKLGEJ5464
 h62js3b9RPHwDbwx7MVVi3RfYzdwt9Rqy+B62IKlsInlxVg8ZDr4zsgcWX4sPvz0TINGO6G
 aELjon7GHBXrOBmZcOCSNUxAiCdgSE3Qf/nQ1F2glgKkw/xHspVktDNWFdxTJpbvut0Lxd7
 kgm+7vpSBIuzo8REbER2Q==
UI-OutboundReport: notjunk:1;M01:P0:NJYIRuTgiCI=;MMHyIN882eCUJGY+PeXH/ZdWnDL
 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
 5iFWiyLpow==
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Konrad,

On 12/7/26 11:23, Konrad Dybcio wrote:
> On 12/5/26 10:55 AM, Jens Glathe via B4 Relay wrote:
>
> Assisted-by: Grok Bot
> This tag has been deprecated for a while, checkpatch points that out

Okay. So only in prose?

[...]

> I don't think any of these is useful as a comment in practice.. this
> function just becomes part of the init sequence and the commit
> message carries the backstory
>
Will do in V2

with best regards

Jens

