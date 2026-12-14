Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FDC606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYWKt3Mm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC3C710F8A2;
	Mon, 14 Dec 2026 17:24:13 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A11AF10F587
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:32:48 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-3282db206d3so7537376eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251568; x=1797856368; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
 b=xYWKt3MmdF+n9C4c2hV1NQvw4y+cEHCS97jo1HvwAqgFZMtBfySwCUhL03Gil67yas
 13Pcb6TiWcD51AHmxbCow4hJlT9HLTvQMAUnd6wrXwLVxb1weQt12NmLvcXRSeLOLEvb
 1BK0U8eWnCSRuCdvKPvC79RxgiJp2VKLDIjK65ah258iNOqakFxgGtTfZKKZ2BHJgAEW
 ayxS5i5+3TbFZEiKWiWjAY3UbGHRTwuerKzM/czy+vq23cVQdUCpewRI/JhHvLDa8dmk
 T4DpN3MSNX3ZZf95caZrfvACDBrNNb0VBUZiCcDJ+vFWK9PPbV+TItiwJx/VvUwHY9X6
 T5mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251568; x=1797856368;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
 b=rjsYeX6lvngeOfTBJhpnqGUsNVTFCQv+LljymbRbQm76z6lJnkIYsnBTfWDeDVauAk
 ncixN6scE30swoPtYCiWi1yjmINO8o0AuFhUxBZduB3RIhA3c+wQfKAfTFrPuP2FtzP1
 zI9yW0KZkDKT8fpF8f3kQUO0Ex6hxVBFUBNCAubtCdds3Puon1yq9klQ5pS8/ihukaCk
 GpBooCii1iFEDH5UPyUnfc4vCvjcogPqopfInsMlFQBbPCi5Dl68N4cJ7K5p6F+3sq0C
 h4u3oIHHnSAhJntIgBEodRxgNvnl5Es1wXYFY9tSx0HsFK8eT3/CPwMUlwrb7JWin34c
 SZwA==
X-Forwarded-Encrypted: i=1;
 AL+hErFV3hLS5+oFLPgapGL22M9i1SLHAg0rmSBoBbaFClo4SiMY7ezdkmbH/nNlThxTeGk534HGXCnpYH8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH75ZJFFTdEcKv0IWb/gvvdOo/ZjxnD/2EN+gYB1o7sgGSBLqCK
 OZAUOozA4G/HWOp4/g2Htap0SZUcdhrdCGnUdsnequjp4dZL7BgPDfc/
X-Gm-Gg: AZFdTZfY8IRRgXa18jSJO6fcrB/S4nZ6dtwpg9yiUPBYOBz5Bp8C7cccEj8Zp5PufDB
 Gjf9IQU2dofEzvs/NjgWeN10rj61a19uaWqtUhbRDhZQPnUPoR4ke1Mg8uzX1Md6+f6bleVTOue
 teknGWd1y5nhKDAPlu/O/T456B3B3UvyG7it7ULL6r6qQ753U2Zw+C9oalVjk1RpFwcDzE8hbyi
 QXi35o+c5lXIjcPNn6xirGWZ3dz2yURCpWIBEY5M6Ggv7t22cBGTs2oiQGY1K065lMc6Bk7tVag
 m+V2QRxiMxNi9erVmHVU94zUVxJXR73qSQANcYZBwDHPePsWIPRI4xMFlOSkoPf9/d7xfHbezUw
 R1A6z7VAuTmx53zalnLCmbe7D840bjuwX0dolm8jQiDe+7+VJ36Br7V54okoHzOTKxPPXlEfSn7
 2FUaJTYKPFNuJqkB9YwxC41VS1/U7vpkFbnScjwoRvHD4Na5HHshO5i7uM4c9pE1iiQYgah5z3h
 JwoWQrSv3/11XI7kR9ZYo/jM/PJjHDuV+tm/v9l+iBl/3UMADPb2bU62zgDodKCcWPXbqcQEh6n
 X4CaajtZNT1HMXxD/buh5zjBuQL9cbadgDVtRN9SEaABJcZDLQDbRJX9ait72cSxVfqKYPe0vDY
 =
X-Received: by 2002:a05:7300:8184:b0:387:3d9a:d2d4 with SMTP id
 5a478bee46e88-389fc93d683mr7765596eec.19.1797251567680; 
 Mon, 14 Dec 2026 04:32:47 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:32:47 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Sidong Yang <sidong.yang@furiosa.ai>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Nicolas Dufresne <nicolas@ndufresne.ca>,
 Jonas Karlman <jonas@kwiboo.se>, Guangshuo Li <lgs201920130244@gmail.com>,
 =?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 07/11] arm64: dts: rockchip: rk3588: add an OPP table
 for the NPU
Date: Mon, 14 Dec 2026 12:32:29 +0000
Message-ID: <20261214123230.1896182-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-8-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com>
 <20260922080114.44662-8-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0: pinned at 200, 400,
600 and 800 MHz and through simple_ondemand (which also visited 700),
the rail at 700 mV for 200-600 MHz and 750 mV at 800. The 900 MHz and
1 GHz entries were deleted in my board's DT for the test and not run.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, 200-800 MHz

Thanks,
Weihong
