Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ACD606A335
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzY7kfMI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE1C010F0A2;
	Mon, 28 Dec 2026 17:31:09 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D32D10F08A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:30:28 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4f16c8604f0so507940f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 09:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798479027; x=1799083827; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
 b=hzY7kfMIM1wAfGo+p3eIEDe/ncJCIRhYNN3+M4GX8g+rfyws2zoU+wQz3eirm+MbNL
 IBoDcPL9aUozoIUbwWjJ5T2tTFCxETSPjPb4csaovNTqGs6upx6oQugkO598EEqR+b0N
 qLkN3B/8q39gk5qu9ClSuKWFbifeowOS9AiKN8MvCql1e4eZuCfgRy7pi4gIkdbciEGx
 TCmpR93VmKIuWS+FCIge7QinZkSvZCImkWpWx3bh8VMFYHd/7LqmrSRPYsEMM/WivgiU
 B+wxRj4Tyio/Xbh9iEH4Ai8KG0Oyat2bnkbZanP4SLMBINe1tCAA5/ezPVwk97wmm9vT
 jmVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798479027; x=1799083827;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
 b=enlSEiZe+HlFvNOKvve/5eK3x+TX2UnRRp9R1immnrU85Z5IuH7zMfPcTBpcHfUjH/
 +aHPASMlKOWSa86pYKfib4TIUIkzyqVE1ion+utQFFag6Bm/Pl4nhsdls7yVFoLj/aed
 Bi19xxtjTdC+4Fn2mA2WsKk3Nl2uugkADlCkXDkS+aQKZvyg1UcAc2dq+0197gY5egvM
 kQMNAJGGxUddqEeQaBwwnC4sFTPHp4GvmMCSmGDYxO4cmEtyUKeiHvzVz0S5T1h890kz
 A6LjQQqde4COqgErN3LRMoPwIaxyEznqJ+zs5uWiXNaajkpWg+biWFT/c8m/12HVcSLN
 9D/g==
X-Forwarded-Encrypted: i=1;
 AL+hErGq2r4Yf48rlGb2ZOtBBYCm56OCkb53oT7VUOWQIv0Y5uujNlJ5qlb2O7qiQal3+45yEqF90P41xTQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGM6zsO27zwwGzhWoZLViS10/oV9jAqEAHIZ1fArT82KPzoARTV
 YYW/3AWdA3mmu9ZVLlHVMMv5gMKMzmS96491XByQlsRqEuFhlXll0wVG
X-Gm-Gg: AZFdTZcpWpCxDSHMJAd10/DPfX/nPCLI5J5jnRmHFnLBQTlbc1mqu6ySvcNy9g++bX/
 V9dMgNM5Z8auMY09bl6HqRAxCKOr1EB+z0g5sl4g+sbA1dt8Fu40qKaAr9k74BzIIZHQ8/4X+OJ
 yMk1qC4kTmD6ssU4QIDZWbI9OxIgcV/7ArMMLABO7X3ZJr49E4L5GsczLpM+cljCKN9yXVUqEPY
 2KfobBgw7s8RX+/UlgLygggAix8xnwQZD7Pb368y017MU0RAfcUSlgGcAQ9vIjLGnZHC9DzWLju
 fkFR4y7z0Hw+f7ZmUhPoZ4hIMazsS46FTOK3sAkb9HnsLNGg5AOUFEedI2ABMTgeu5FEtXukRiy
 dwL1nGHtWDQA2qqmt+qcdM+N2nZ2Lcy/7SfxEUJQpVi44vMm0MK4v49NNwpf3xcklM/woEIcNo2
 Ri8TpetuynZAE2S+vThpmTF5tr1A3RE93420YDzJS1q+EFf6WIQmN5qGVhv5+MUtr4LdiAm5gI3
 EVN24rCL7G/TRLxdj3Uynec/5uQ6pgxQt90BZOxE32ad5ZINbqdkAYGKMN/QntnzTKYIp5/iF96
 JD+ewOGACJbYN0e51yb4cSYL0WuYdTpxSXPxstDoILZyH+fin+Ci04gC0sPAovOT6mnI+BYpSzW
 oBoG8ijmS/MzlNhDs4BRH4VYRfiJHU+qpG/8/GdXVTCKA+ZndIQ8mphjJz4HL6jRJIsXjCsCJoC
 kYFtz2xKlxpBvrhG8i2R6Og9R8
X-Received: by 2002:a5d:5c05:0:b0:4ef:6f5e:7bbc with SMTP id
 ffacd0b85a97d-4effbcc8530mr31445787f8f.28.1798479026299; 
 Mon, 28 Dec 2026 09:30:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm45977857f8f.47.2026.12.28.09.30.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 09:30:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de,
 griffin@kroah.com, junjie.cao@linux.dev, mitltlatltl@gmail.com,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Date: Mon, 28 Dec 2026 18:30:21 +0100
Message-ID: <20261228173021.55758-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205105528.33771db4@kemnade.info>
References: <20261205105528.33771db4@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 5 Dec 2026 10:55:28 +0100, Andreas Kemnade wrote:
>> +  awinic,pwm-input:
>> +    description:
>> +      The PWM input pin is connected and its duty cycle is combined with the
>> +      brightness set over I2C.
>> +    type: boolean
>> +
> Hmm, shouln't this be a type object and a phandle for a pwm intput.
> But no idea what is a sane way to translate brightness input into pwm
> duty cycle and brightness register setting.
> The driver can just ignore that for now.

Neither the Nexphone nor the Kobo uses the PWM input, so
for v3 I can drop the property and the driver will keep the PWM input
disabled, if you prefer that? If a board needs it later, it can be added as a proper
"pwms" phandle together with a way to split the brightness between the
two.

Thanks,
Luka
