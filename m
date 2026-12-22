Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07207606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 05:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=LoiTfrjE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ac57al7p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0748110E8DA;
	Tue, 22 Dec 2026 05:31:48 +0000 (UTC)
Received: from fhigh-a8-smtp.messagingengine.com
 (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0574010E99E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:31:37 +0000 (UTC)
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 6541C14001EB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:31:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 00:31:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1797917495; x=
 1798003895; bh=KTVXk5UJa0uBfhrJyuWmy5J3bksJHrn30ZvaUnxeWOg=; b=L
 oiTfrjEktfV/38f59XPl31N4e7juPWjL5dh8JT+EaCGKO69OKMZbEnznov0OzvJB
 SlNO5nttDUX18wI+xfEIVpkm8zoDMI5zGII+J90rMXUkKd+gQZ/PFnM/Sz6WCHUq
 GT9fNLlIA/rPGFR2cM8Dxt0ZgWq51krDsCrTXVOr96WrUTZC8D4oysWXK+/SiK9t
 V3g5HCs9h4B5Xk5XzpGYmhDk4rLsndQi4a93zCNpm91IxYOyVRDdvmCxv6ItiSn+
 oi6SRW5WF95m0ZBwR2G2QY+6SCCfWy6WssEBuUBaZh+T40DEkl0XpQpNc84e4XfZ
 tmDYj83mvRbQcw+KDpO+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1797917495; x=1798003895; bh=K
 TVXk5UJa0uBfhrJyuWmy5J3bksJHrn30ZvaUnxeWOg=; b=Ac57al7p85yNQ49w0
 R+7HeIt/e5mFnpQl/lDXf3JvySkNYoKCq89BijcNMqgT/7c5Ry+usRsEcCtAs5zN
 3e9xKwcsx49EX8wI8wi5Qa+cIgKG0iLgLDadjR36Q1RhCKKUG2y0n1gFOwwEgSc6
 ANd2QRchLfTKZMXcPnb5SwSR7Z+Rqch1ApB1Ep+D9mPTOonRTTKRfVDRs+CaQD2h
 pPMfqqAT+yJIrkSU77VWyeERYBCA0CTfd2bEZKfwvtMs5wdMOTr8yBskOyQ9Yp/t
 QRxa4CTvm2/Tshm4hPIvgvclHZ0sxAUM06Ofw85Bv9wFj5RewY6rrQQA+eeJX+GQ
 9RnfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917495; d=gahingwoo.com;
 mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:G5K2bhHHECwX3LzErxEVMFhCZ/ZTKvb/hiBsOT4oXLAK00t
 C3VYk491a+XEMICypMMFpl8eV7RtNPVxCexeaUruZE1st8wD4c+35rItrHzXjR7J
 ZqpCJCCZrpRa497ay7wklIfqK4P1jCzMHyweSgfo43mA1DhqKh3SnsEcLktUJXbR
 cJzVmuCSN6AzcR6yyDBEea3bKrX28Lj6rkqvuuKlRiBajbr9/LJKU4sfkkDet3//
 WRYk5ACrrARMVvkUEH29DalMxYJyHZ3cygSV3Y+hD26vKRpGoDWnfV939Km6OV3w
 2cWHVZCGWKY2G1S/BJ9Jnr945ZrndxQ43C+irww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:YVjjwdRYkQsukFQE7XFpMQyx6Oa+bdAUZSioknxXcSY=:DH1EFUheWOIAy90fCLCHVeeshCaxo/ab0O7PxyeDKEY=;
X-ME-Sender: <xms:Nwsqa3Oxk9l0KEDoVTnq5Odo0mrlJ_YqV8ARlAmi10ToZRjQplTMgA>
 <xme:NwsqazNhLUG4eCSeiDfV9PVzVH5tGmOT4vFbFYyEqooHktCVbjAm8HEqqMHLMbejM
 yWo4WTkyajPtxqVGbCq2DH_AO6VRN6LFkPml273PUAi2CMfHrdMvOvbqw>
X-ME-Received: <xmr:Nwsqa7nvSah26d6NMqiQLJDQldwJsSRyYMSAAA_7IedIT1BGlt25QpyFJkakr2wgTq7_bU2j0zg5YPu9P-Q1xw3nbxDW_5hWHXE48i1Dwg>
X-ME-Proxy-Cause: dmFkZTEd6pAJDXwq+2rzR/auOvu5FL3o2HMjGiwNUXaWZ8QvQFCIp2UeBxSbuH6wR2/1QZ
 Wu5Vz99WPpoGPmdjPSzmySqxEm3HF2l5A67tCawzJBRWYP811deoZbYdTLT1eK+Y4rrUWw
 sAmGb16lwLIoxht2TPWOchT23wie4eQfZFJLdMYIwtuCKx3SbLLDWK+wbSbWEQBdxM5ssL
 eNe51SdFCdcKH/zJmFsuvHn2eIcCg3tZIpFbP1PZT9sIUI5JzivzyCfrmcITTYTKeIvWBH
 4sZK5JIRcfdliqJJD9Va6vxt0hvEPetvqQQBOG5Ycu32E6OqtoV4EqP7nVS+1yCfSFz2Ay
 Nu+8lab2P+PxsWbGvSGRcVBogvJcawFUy5rb6u887qSbpM2YZmiLaJiupqA5uWkPfkkqKs
 pWZcLvLzEDc7IJpMON6K0Q/m81ZVDlHGZiYjgzd0VOjY4hQu/sqW3yflPO6opkigJ4AzUM
 KqFgf0zFHU0XzAUMLIJIZ6tduBxguKJSlUKuCVGij+v8nvTN/DnJuSc5OTl5F4y/yAb+Pc
 kWS6slKhS6vDDkEiWglx/HjKHhhQUjpx0y2kpd9X/pAXVyF2NURPL6v4ZOMrObQLdXHFYB
 +/0cA9qX40h6YK6hc6i7a+5Q88P+r7MMZ9Md/uIwUSR7JA8IZ8WDG9tQ1nOw
X-ME-Proxy: <xmx:Nwsqa5rZn1D-U6H87DilJLwT0vs3RaTB2JlAZATH0K8bNbfD7hjU-Q>
 <xmx:Nwsqa_7Or-n7P78ULDg7HqDSMNw8Kah7YT6pfPKzZ2KVwuXoShuQzw>
 <xmx:NwsqazIO45OIN7mrV3eWlJOBtw3pfMJbhJ8RoOs12e4geViGbnwYBQ>
 <xmx:Nwsqazl4FUysu4Bgr6hgGDtQwAf3U8-C6Seo7wrdvpdgvvK5LHiaZw>
 <xmx:Nwsqa4I0_74AYzizWdvPSG3fsAiS2SRB3XXmQjz21EBt6UjM6UcUI_v6>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:31:27 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org,
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org,
 zhangqing@rock-chips.com
Cc: ddrake@baylibre.com, royalnet026@gmail.com, sidong.yang@furiosa.ai,
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com,
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com,
 diederik@cknow-tech.com, alchark@flipper.net, leonard@lausen.nl,
 vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v19 7/7] arm64: dts: rockchip: enable the NPU on rk3576-rock-4d
Date: Tue, 22 Dec 2026 18:29:46 +1300
Message-ID: <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable both NPU cores and their IOMMUs, and make vdd_npu_s0 the supply
of the NPU power domain.

npu-supply is set because the binding requires it; no driver uses it
yet.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
 .../boot/dts/rockchip/rk3576-rock-4d.dts      | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts b/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts
index f068794e48d4..72b251d396fe 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-rock-4d.dts
@@ -722,6 +722,10 @@
 	status = "okay";
 };
 
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	hdmi {
 		hdmi_tx_on_h: hdmi-tx-on-h {
@@ -779,6 +783,24 @@
 	};
 };
 
+&rknn_core_0 {
+	npu-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_mmu_0 {
+	status = "okay";
+};
+
+&rknn_core_1 {
+	npu-supply = <&vdd_npu_s0>;
+	status = "okay";
+};
+
+&rknn_mmu_1 {
+	status = "okay";
+};
+
 &sai6 {
 	status = "okay";
 };
-- 
2.43.0

