Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9526E606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gv+YIC8+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 287CF10F8C4;
	Mon, 14 Dec 2026 17:24:57 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95E5A10E6EA
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:32:45 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-33fb4680717so8162789eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251565; x=1797856365; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
 b=gv+YIC8+UPtLdcoYbmDbAimz6Ohzbv6xF97j50RTFsMkIefS0gksk/7icJrFyxneGB
 AG2SYYpnDpP93rEGvECtKoS/BO7C92xoN1wx550ECrmBMmlLdQu0yd1ZQZRhW/ArJAWi
 QJgRm/v6H56lczkDnoIKG75K9IqA/S9pkQfAWaVxAhqwp5oVX+rjhWMxm9vivg8n0gQg
 JsfW70DI5UOeDQnbDJKelq3f8JnkPxqKe0vp3iHzkIV2yA851zE4fANrokvtiW3vQAKz
 pvDr+jN8+roNSoTK1NQ1VJmpI14vFHvoxaylH2JXNi6IEbUXajWREqjtqfK2Re5wHNOy
 +KbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251565; x=1797856365;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=G5YvqSRnggb8IxjZRC5Ey3a7qh0KAXVexNW38TRKHJY=;
 b=sT5tTyORw2//XIY83oWYfGO/ApeOcDDE0Jwz/tecQ01aqjIgfRW4af4r7hySlWMuwz
 qWAlbJaTYFw/FiGNIoh4TzzoQXe8DLoWhJUhPUFHdgZo8G5EEOLpEmpHBEYYG1IbzHf+
 hcPWI0TAb1bqnkv1WL39vKyiBt6T8yXJ6f8tE5wK/qrmbCOc1+3HItyEYAkU6bjBYdes
 sQWfbJ4Sa9uyJ1I0yOVIZQNdqclJvEFx+KIG8TMWic6MiCJByhlF363DiR8sjbwH+RDu
 TTCTTtCDgI/xtDo+tOdjhBLWKzQS2aqo+Q/56xkTyngbXQYWBXlyWVJIQRaySSWD/gOP
 eWHA==
X-Forwarded-Encrypted: i=1;
 AL+hErFxcG8+6H4LaAGE4+Zjqsf7Rrib8Vwxp77VoCzOZ5X684AANEs0VSfZHri6fvcOeKW1kaoHaJGfz30=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/kHg6eewIzW9TiTZh/yY8vSQfSV0E+f/WlVBJ/Cd7/knv+EZtJ
 d0Iabp6/GBWD7xf5OH20v5FXRu5hkJ1fketjQrTMuEYq6W2mZfAhH2p8
X-Gm-Gg: AZFdTZfHLA4sNcKlAnLy2yjzvlW4R/qmFUVE1JojV+IIISjGl1D/f+UyhETnhadpftp
 pPJBYZdeO1B2sWHEhzJk/bBBEtHKal/hiSTqeQYugYYHRi6khMZ9SxLk6EIu5qAFB+U8RCLmi+4
 yGAjFxth/cgWEaej5+dhlNl5vMwewNhANmF276pGgmFWxF6yAv5bmyNTayN0z5NVjFpdz3e+C3K
 ykJVHC45+UEl1Y28DWC20dzvRkLZlHVGMCgwktNjvF8sxR4P/J9STm6b5vsCtgPSrTNx9QDcVOJ
 rSNEZFrtKrXYpNv9xCS9IySlyIPqqanJXJMXfXCRe8EEv9QZXXyXwsaQA04hZZwQWTmdH9sqmbZ
 +49UeoHdKP49oeSfHt37JND2DaRLzILy2eFEtQnSVEnOrwvrzALcptmqaxBCfi679piJrHcgxln
 p+DCiO3AkvIRWP1p8Rn6C49hXbgQzFe+50lOafuDWwourZKQDX/+zhVPw51gXGJxZ6xruasym/H
 ZXXV2IFB/qQQoEJnbWefQh2SO7rEWlN6sf53U9NMD3rR6n5H69HEtyF/jD4jwopBNjWrMafjFYd
 ypfz8VDDe8YBrhFg06aJXs7HaL/TJZh0qpIK19kLqVuv+rjE2c/d4C5UbanhLAD1yohe/aioE62
 0tkp+9+k8dsEkZ6tT7R6d
X-Received: by 2002:a05:7300:3b06:b0:387:3032:8cfe with SMTP id
 5a478bee46e88-389fc956fccmr7280914eec.25.1797251564757; 
 Mon, 14 Dec 2026 04:32:44 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:32:44 -0800 (PST)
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
Subject: Re: [PATCH v2 08/11] accel/rocket: restore the NPU clock boot rate
 before powering the cores down
Date: Mon, 14 Dec 2026 12:32:27 +0000
Message-ID: <20261214123230.1896182-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-9-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com>
 <20260922080114.44662-9-royalnet026@gmail.com>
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

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (report in reply to the cover): five governor cycles of raise,
drop and power-off with three processes, and rmmod at 800 MHz, all
ended on GPLL at 200 MHz with no reset. In those paths devfreq had
already brought the clock down before the last core suspended, so the
restore here found it at the boot rate; I couldn't make it do the
lowering itself. With another driver that didn't restore the rate, a
power-off at 400 MHz reset this board (in the cover reply). The
shutdown hook wasn't tested.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong
