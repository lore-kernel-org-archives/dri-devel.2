Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DD0606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j5m2Bm7k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1536310F02B;
	Mon, 28 Dec 2026 17:34:08 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E401510F02B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:34:01 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so44906575e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 09:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798479240; x=1799084040; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
 b=j5m2Bm7kWKGrNfPPC/yGE7T20cuVC8d/tcIKBdeseTW8f+zqirkp9HfgHnJDyTQSTy
 iN9QOiDRoPxADaSjLidrCwnksJXrw1+Nyq03DiLukoMENaXMG74zNX7OARpqdUw4ioz0
 eBPm9BZFuvp6ZsOx5OJ8i1czZqxkJWmSIqWLFg43sWgTZ6wjtMrutg5vsfEM0Hx6Nj2z
 q+o9lpjaZJbLLlD8n8WOtPHDw4C9kQIG51oOINhI1NC/+0oNm3CAnYCryuErSVwf4A2z
 WIqB716EddHiBwgw8ocAbq+PKbjPeo23N4zcsjrKUAoAeOVp3293GUOvmF++tUS1mSIj
 939w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798479240; x=1799084040;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
 b=wjFeHrok0eEoZWQxlputB+Edjh78k4Kj6T2bNs6tP4oJcFOPAGtAzxke8reYiZpiZG
 DOr07oC1SkAIUXkibviP2kkzh9a7G14l2ulFxSudjPIBguqgrUNqvQSwkln8DcidSE3A
 WfF15xtCV/92WerCuOvgvCMbvyvbvhHAuifLkqG9b/QDNVivxAd3FI5PFWZpJrUAYvXz
 56qofIzevCIKpIhDWFQUuNOu+DYqIsc7gRYiy/1Ols2LCo/KKIoq0uis72O7yXE+y0DZ
 6Ei+VtDZyEO5vl0A74NVzhzVLiX171+TRrD8HFJfwBOCehkML8yULOlbteqNKYKdd1yB
 73fw==
X-Forwarded-Encrypted: i=1;
 AL+hErG7tPD8I1MpzFWNziZYnOXy50mWXzKHF09hP64vjEJZego5RAY8ioxE98AelKTSYIHzjyuvD32kQuQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHmmNoDQQC5C4/0F7uF5bdKmsbRDCxXFx9iDdvwSR4/FZViiSfo
 V6dyvQ7RAvonxotlM4qy0KovHdC0TWtkK2ebVmHef71vCiGg6oRfgcou
X-Gm-Gg: AZFdTZeyn8B8PRSniIktFthefyBk81scOVg9FGmBg7ftdcmcu+FtpJyMkasnnOMt2Q1
 MeEiNaPHwhdJ5UeeBNYwvJTEdEjRpVbgOuoq547dXA/uHk2Zr+rJlrY6cOU/6pYGYBBaoT/Wiz9
 zeBooUwwS/lHiP7eBTs9pX4z+B2xW5dlaVHGKkE2PzCDdACMmdJ4psjcwP7LbGN+YpT1YcOictJ
 IHR6Md0MaSRHVG6yivcw6reVhueq6hE8I+t4Go82Iv1WF/rrKeHsasKocXlYYaZ0mQjQYNU2aYl
 iC1FnnBOUuM6tlL+gd3vW8wPrrP53HNqBQ1AjZ4bwGWMNVFx02D0CqAlQwiX71FeTtD+/r2IXoK
 7QUR2epJRh8SdaLxO/JBCXzLbQtQQ8foA58zevzJAv8qhg45Vg+gshDhEX/WsGFs5/mjPUICSRg
 F9rmX+IS7qPXGtjWAQm9j4eRfJTSh21qBzqk3SecDCojzJ1PhS4ZakTVEIeDINUjkfQaC9c2Ato
 PkSFSib8mYFmxQ/0DWWBCf6F1XJY8m5Lv85+pne/aqiwH41PBVo0/72/3WqKEN6Izzn7rvy6805
 vNkuVVEj5On3qhbpdFqOOxQnRA4MQVjxnoV8N1g8OCjmIomumye03F2uPYyyGBe3WA+8BOvl1o4
 VLOSn0DAJJG5ijGzO5DxSsMrsgrT0xf7efLj6H4oyDzGAkK/bkcn5gnd9Uf5rm/Ct63AgmGmrvE
 eGUzULvq5IUJS7xIdwoHx0mNpR
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id
 5b1f17b1804b1-4bdcf85c5cdmr328887835e9.4.1798479239928; 
 Mon, 28 Dec 2026 09:33:59 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb95c42e5sm524457655e9.10.2026.12.28.09.33.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 09:33:59 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info,
	Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>,
 junjie.cao@linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Date: Mon, 28 Dec 2026 18:33:55 +0100
Message-ID: <20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153239.4107a2ef@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
 <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
 <179681574315.43862.5332645907446183833@kernel.org>
 <20261216153239.4107a2ef@kemnade.info>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> end mess up with the parallel submission of two drivers for the same chip?
>
> In general before doing anything else, do your review comments indicate that
> you are fine with having two separate drivers for AW99703/6? Looking at the
> diffstat for adding AW99703 support to the AW99706 deos not look like much
> similarity.

Some context for Lee, since the two series were never linked on this
thread: I posted a separate AW99703 driver in October [1], and Daniel
asked for it to be folded into aw99706 instead [2]. The result is v2 of
"backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
the same compatible and the same awinic,aw99703.yaml.

Andreas is right that the register maps indeed have little in common, which is
why most of the AW99703 part is per-chip data. What the two chips share
is the rest: probe, HWEN and supply handling, DT parsing, the brightness
write and the enable logic, and the fixes that go with them (the chip ID
read before HWEN, the initial state fix Andreas sent).

Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.

[1] https://lore.kernel.org/all/20261016162912.64581-1-lukapanio@gmail.com/
[2] https://lore.kernel.org/all/atX2Sf4GJNFYq2ZY@aspen.lan/
[3] https://lore.kernel.org/all/20261205005118.884885-1-lukapanio@gmail.com/

Thanks,
Luka
