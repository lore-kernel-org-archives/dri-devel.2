Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED08B606A684
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 19:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jsgoYxgw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56DDB10E6BB;
	Mon, 28 Dec 2026 19:33:03 +0000 (UTC)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11FB710E6BB
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 19:32:57 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b8e3244f6cso51065697b3.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:32:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486376; cv=none;
 d=google.com; s=arc-20260327;
 b=qxYIhPpa1feWZFgefJq4VfJR2LO+uDokGxlYJmJ6Jz6+15l0NHQqw/gLxe1n3wTLcf
 xKFjGSpRNSS4gd1c17Fx8FeBuzWCT2XfM1GSj9uFotkI7mBr6pRf+iBCqjcvM+3WAoUB
 HPhuxLNJ5/iZWDs4PNbTK3z2BXie7moeLLQaLgfyx6ezfrXnuLaqJTgZlv1gwMYaJ5DM
 bPm8VUA2Dsd2QrRisG3p2UTiA9e0iyQIvlXBPVAmEfRyNhsWHkJCq3/EH9gqtb2RfIzo
 Fce6KF5OTeRM57oHQzXqA0EJy6raOWRcUZF7dfYYfxg19t9sCRj1CEd9VzFlXsKom3BD
 QtpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
 fh=RIrj5TSvSuqk66DwtLtCcH9O2pYSaZE4p45ZvsYHYXY=;
 b=Dnt0bkT1Yc/a1zXPxcWE3wWAiJtsFa3z8Gc6VXowKzgPBUXESdXXLshkaY5/S5+Wye
 llnjzsO0S4cL8ICAAziphBeyRxg3YCRQUavqCFr+9iDYWgCxbnY+62KRJYdnvcldwKVt
 T2XE9+iuf1hgtzL+qIgVjTVHjlCOw/VhtKqBAwRKB2zNC81bLSJgJg6/X0ar/kUfDbnA
 QN2ulaUl3Ey9c7vYzerNaX0086TqH0786HKMLJK6gWgAFLS8LMEYYxVOYYPtaqSdyknm
 FhroKv97Budr5PgNPvrMCXjoqcWgAHgAowD2VxGNw6blhfv0xVS2s38+y4X+tOpHXQ0z
 wLAQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798486376; x=1799091176;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
 b=jsgoYxgwsWHQOYVZMYCzhjJaQGOemOUta+R99FzgbaA5tMPsEO71qJKqmr4sibpGx6
 GSCxdGoJ7Vavrl2osFKc8G7V55BOCPye7pnxAXStlOpk/pUs8PII9m36p5IjyA/+ElqO
 JYSDzF2r6aETRyEdw1tXKo5PbjiEHYxA62nhuTAsnL7pB0bYR9Ld+DcKYmhLJPtkpLL7
 lhCfVH9dToigCsL/Q1GlG+n1TFOnl0mem+mKVmV4NURnmeVkaxybyUcCpbZGvfuyT6jp
 TKybw1ZFEkM8hatyq2j7g8vD3cGHpcXg8T0WrhMaIwX0NzSjWH3MBuPN4J6bQp8BvEUm
 TZWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798486376; x=1799091176;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
 b=v/vS2qSLpC3iVHbPAFdk33RvANczbrKuOk8fN5oijH+Qiit+G0bTQ40wI02dVLNQNt
 QOtlKBvY3VUqCkWtgSp/9gB7SuufORi1DNwXx+hD6xLxaDvtEEoRPLJdsXa+zLuxWoFZ
 Z8QqBPwBjFnazwttqJ5Fn/Ssw8RA51oiS2nRg4KlpOL6feE/mNfhDqQVaTHxIf6k25Gw
 ZMAtXNSwICbWxgBagHtqdRz9OGEVG2eZuVcBYaszfscK6rMF0IVSdaQdErl5uTpjbwij
 zdtIclgmrW3j4n74cUkUg+9t6Eti5fWg1Qn8xKGB0a6SkZvguef9mAHgA7UWzJeaoilF
 TG4g==
X-Forwarded-Encrypted: i=1;
 AL+hErHN7+oTZkm9chHY3BKV8fAd2vpDG0+QmyXA6/yJa7Xvkv2XrnXHHoUa5vpsDb+Lvq2Ly/LjPmLAA0Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGiV9ZS+x8oPMKCDe6401IvhW6z76WV4gBTw7IFGg7JOUBcg5cg
 ueOCJ3myUF38TBlx1SH5GgnC5fudVRLR7Ras3lT6A5I+JdaO05pEy2Qo2PgJpSRR/OZHnjvS2jG
 tBU8Dt31hijxPqCAmJ0DWTx+5Fg7x+6UGERKSPB6D+Q==
X-Gm-Gg: AZFdTZcJLAJe9Ek9nqsjOapMTgT3GDk+abp6w6jMBf18e45XLWPxpOYQ7106nmJ9cOC
 wZh/7z9EK0RE+l/RHUEFzuejMQDHBIyRcGCAezPmP2y9V3VZVl6HO16p8Q0TLjhTh3s3gFn3Kyf
 rM1TRNABYGyZLjDJ3ecV0lNEsWLhq1cRFx69P67gHAeuX8aWgzw7c2bE9aon+X7wucTcxcXM1Zp
 1tQElD7T0Z6pYfx+KgdJNvENdx+0w+et6o8iMw40ci/BgGHm2ovVAKNOAE0wjxZZzX1eUhVoLcg
 EGlFk+v2PASWs8uQwb1bhMskGt1FrO2VxM88DeBqh9HMInyAtAlL86qrOLgk3G6JXnTkwHTNOQS
 TcqVnmCZoHrX4VX5wO3gw4lTY7AoWkWjOKsdVhiBKzn+EHiSo5dBxONqKW+wdQBfMHU4SM0Htfd
 VjxYLpdUkhOmjZhvg=
X-Received: by 2002:a05:690c:e147:10b0:8b9:2e8a:dca with SMTP id
 00721157ae682-8b92e8a12a6mr34154877b3.32.1798486376119; Mon, 28 Dec 2026
 11:32:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:32:20 -0400
X-Gm-Features: Aa3M54oCvsp565dsw2Z4UqhMOSzKiN83hyKZH5YOy5c_69Vb7HO_oKLR2nPHa_4
Message-ID: <CAPGwodo1_VH4ttKz01kQwXF1sA_NeTJu6tp2ybsd+DiJzA0mnQ@mail.gmail.com>
Subject: Re: [PATCH v19 0/7] accel/rocket: RK3576 NPU (RKNN) enablement
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
 zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
 alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
 jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 01:30, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> This series adds RK3576 NPU (RKNN) support to the mainline rocket
> driver.

Tomeu, pending any final comments from your side, I think this series is ready.

Thanks Jiaxing!
