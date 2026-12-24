Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCB9606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=jdn9Fn2Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF31C10F279;
	Thu, 24 Dec 2026 13:07:36 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E71C710F08B
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 13:07:14 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4efee1d20d1so1439384f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798117633; x=1798722433; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=;
 b=jdn9Fn2ZrTgAF4ojJ8RDiPTjz6MJ6gA6Qw/usWOcIdgAKPJLPzO8JobPGf9cVtVc91
 msU1rqG8B4GNTM9mhe871V39soREyhUyBxjyBo/gZEb6gIt9V9nCPNSL73CB4j/t2yNW
 gP+P41GQq+Xjbz59vP3Q/T/iPv4T7CaqO2HNfotdn9ezKVg7jtxIUMrBWoUnckMl6G7E
 O16HfQjgWB3oWUUIjUWuhvwrcf62kl6CkPLnHPnPwTg4s32zarwqNBxmek39wMvuqn8D
 XlT+YzSXkGgptzALanBIbSGKGbzONB+dIFTa0Eu+WT/stvXXClWzHbEyLs6XZsd+0dzj
 vF9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798117633; x=1798722433;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EY+ngGNHpqRCHoztdLyXs/pWl+tcyD/I3x5/pVOtuP0=;
 b=NiO9lblW2IL3qlewjrAP84+ltikMCRFHx933hRd3XnkOZVYKksKbhOslj2jNTzyCcR
 gH031IlOYmQLnbsKDxsa3uqLy3yWe3gXvGj1REcALOlX+EdFR1egpFdpYT3uBtQj/kaE
 qNdiUJgHn4hOH09I8mdadfVcRJw8ci416Wx+Q0nWFIMIVXIHJxOkhM6Al+++viHGNauh
 eW/u6WTXC/3wfMz89T1QyRQQ2fWQjQBICMZ42+Qlpq6rAvahVIm0RyUyQ8HEIYJcpCUH
 92aeAlF6ftVe2MRb1umxAUYuRApqkkQ1wXXOxVBiaIYvvpHSXBaIoKOEf0FLJcfd8qZn
 1G2g==
X-Forwarded-Encrypted: i=1;
 AL+hErGrSXjO+lHExssjfe3j4CBPjoz1MuOPcCO2wK/rRJII/lx0qqlgRfLa+/X71i1cW/RibDXbl5DKTOE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLP4Iew4Xojkt3CapBOHjCpHM9qJG0ZU58Y9c4ci2PVLOEy49P
 HLNe305Mrg3AifDuaArwZDTslEiahdFy66gwUGjBgzf7aDslO8t6Lp954FXoF7XKFPH6aKZc8H4
 Gl+4Z
X-Gm-Gg: AZFdTZd5pW8DoK/EeeqFIXfjCw4KC6ksu/Tu93yq9nDwFdQOvTF9xp6weU2DwVVYOPy
 VvMS4+uHwOMoKhvb0481GMUY5eXBVewr+VZDmHOnZRGBGEiFaaq+rJ0baUxJHbFtN4EAgvnFUc9
 hAMxq5aGfIwtYgXcaaRO07BqAxI9RyVLKBuqNT5mpiM1ToWl0bIjnqbcMPzZcnoR+YXEcqJaluW
 e90EbDQF5wjr4efzzUCUEzGzPg1/I6HgC3G0SrGIK2hq5jbCo0oislHJeAldA1YZGKS9t9Aw0AM
 PGAWsCvvO2N4uXXa73xb5G47Kkx/6oldgmQmaiwYWAs6N5xGeMxOEvUQDstaCb4di2P88pqlUdQ
 uDATAnfF4aisx413q+BvKR6dD/IeHKmRaFzmIURadk8xwl+pXjjndoIg8aA8mLU9FVYHaKWMCrD
 NNL0w2gosxzJpI/Zab8p5eC4AC27SpRqlWyT5p7Mt3qsDiCSooBQdLjrfigOfDZ0WqzXAze7/Ly
 ScCJzbqn76hR1vYYf9vE5di/+5LApDoQrsjRNVmGPcBZ5uqcaSBRiZW6JVFWSTRGbBZuQnoINl+
 gFtarVLWf17+lJnUyPUx+hX6oKViTkaD76cTEtcJqY1IubAwmThugRHO+NdDkm8DTzg=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id
 ffacd0b85a97d-4effe8b8679mr15535888f8f.33.1798117633274; 
 Thu, 24 Dec 2026 05:07:13 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 05:07:13 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:49 +0400
Subject: [PATCH 4/6] arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-4-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=729; i=alchark@flipper.net;
 h=from:subject:message-id; bh=AyeFRfuoezOh5w7CKsmhdBF/X3mHUwHcYpJxEDHHLUk=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSry5/SXFaM3RvOPBywrXn1BmZZ5oOFtafxuDUlD7x
 +VXVk2J6ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCq60wZ/qmn6JXeTou0+fTa3jg+juuzcmHyebnGTd9TL6z45m99W4vhf6RhgpD
 InwXb85aerfD/lykRvHu/0r7zeW8es3K/uZnuywMA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The HDMI/eDP TX PHY on RK3576 EVB1 is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts b/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
index a9b27cdb2dfa..6ffd03771b01 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts
@@ -410,6 +410,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1

