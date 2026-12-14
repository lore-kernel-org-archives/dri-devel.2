Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC963606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=bdAM/Ez2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VH96qTWZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 337FF10E04E;
	Mon, 14 Dec 2026 06:45:52 +0000 (UTC)
Received: from fhigh-b4-smtp.messagingengine.com
 (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FB8A10E04E
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:45:41 +0000 (UTC)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.stl.internal (Postfix) with ESMTP id A176E7A0098
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 01:45:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 01:45:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm2; t=1797230738; x=
 1797317138; bh=jA4a/Dpf+hudXUFqCR1NCvO2Fk4sohyXXSNIqXBb7OY=; b=b
 dAM/Ez2/MIxlyCsV/X+SJLNMGns3x2Rk1fJ3rQREW2svwZ4TS8MCmfpNAWfUfkiU
 ZWEE5I9IfkhaG5Etp+ZfhKJoHSAHrhkPYWgXJIk+pJKh/FlR0C1m1Xo15U+Ftwxn
 d8Z8XtDMlfCoxcfVGetdNB0ePRS/4cugxEELmsslle2xVRcUhoL91qqryJi9EL41
 jD0iNGQxmKpk6XfeTcw1lWzVGOMcmFjeU16EAVkO5hQzdVY62Lh4Kb7CYvfza0FP
 bY7Ga0ZK6WcHEhMCr+Kyt0cMXQSGyQA/jxWPmrOx9a1EE2XztYGqkZP+jDDpubLp
 5r1vKLcIKi2WTafFWUT8g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1797230738; x=1797317138; bh=j
 A4a/Dpf+hudXUFqCR1NCvO2Fk4sohyXXSNIqXBb7OY=; b=VH96qTWZApa+A34x5
 Qj3nSS7lx1dHa9aKcpJFqv5NP1KXz1DaRyCYkLeoTM9R6xZpSZw4bsCl0JqJ/2Yr
 Z3w+RRtSLqbPFdC10bZcDDrooxEI/r/PnetWblrhQeb6v8pAz6ySxyZrrcYwfAU7
 xQH1bwSrpGDlzXUoT2QdMwA0GrKV+L5kxIIGcmjf5ZJbYdkb8gmj8tODI2PEj7OM
 AQyhBmc9BvR4OCHJfTLr9Evc0r+0f/nxJIvpuwwz7Y4godEs7ABbHrkVrSleyIIw
 B8U+9lhN0nd+77bKcGumD45hxP/Ohkca/BNwzJsBRnv5VoYzQrNnkIMCL8rmloya
 y0lEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797230738; d=gahingwoo.com;
 mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:SQv+AgZeDAw33RigOqH5xMAZ0HdK7O9wvoil3XFsq/yqa4C
 OoTAhDmJovPH/aClhQrhwVtbW6RoYd/UIyWMn5gTjBxz4hsuQXKKWT9JJAW2N17/
 tXjTPCDLdcRQnY+Ej/cdAxrZPq8iplEpEUZCayfZx5bb1uDoiBWoqw53C2q3Mkbl
 1wU9K0PYoe9UiSqJFkD/KAYhnAFoBBANJzzc4dUO3fhP9ttYySILWtwBWqDGcwyO
 0J2b2hacFebkCmckg4dTLXMfYA26qS5mH5nKF8iI0kYOk2m4h22NNBvBFOMhEb8Y
 tw6panh8LnnewumSutsJBeyysxCHB4KfhLDRHsg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:IJpSxi1bsEpuyrCPUvDps0RMrU3ccdYk5AU7SGi+sms=:bvFwSmwSmAksjJDWOzUVw1xOj1wm7f3eYUWttzsxqHk=;
X-ME-Sender: <xms:kZAfazHmHZ6CSdSB1fNIe7URISa_cRfKXTdthPGFTHJ4BPffjMXKrw>
 <xme:kZAfa6UmoFd7f6GVwnsxRIpPVxbcE_0que0JefjuiO0jFBG8msVnplsGcx6MGHNcN
 _eq9JguoJdMCtWlNug5MSACGdUvfAkY-DuGmmt3-pdHnjVSy4uFuow>
X-ME-Received: <xmr:kZAfa7xAQxBj1vCJzw9VV_g8xO-xvWQNWCksy5q1bR3VXiwTvRlrCUMhHlJ-e1ycePiMHdQimpcxy8b2Xk6IMen7LqSbIdQS3nQDKI_MGA>
X-ME-Proxy-Cause: dmFkZTFTaRsPAh59cpI6RrRmqXZAJ3dHX9Hk7RnwTPXLD2JpEyz+kZZSVy8X1770jdhxCO
 V8I+5v4fo4h83jYNguERa00kCbe4w22n3hLuCxI5GM2rXgSvnvenzRmKMGPlbVi8WiBUI/
 EMzJUwvS/YC4QZLHv2l0/kgY+lxI7UDhOYDBgsN53fz8Qd6XaiypG3tUZKXtmJX02ioju2
 OG5YA6rEIJsWe7J+OZykNX1Soe3I1J9M4VA+weD+7zDfmOSFDG532Eh70cAOvkPgB9xQwX
 ZPxAEdfnD5ozLL0n51IKoFeMjwaD0o6n/egThOia8AkPCXRG6olx0suQIJjpdoZIkBw2jL
 2dz0VEMC4uBryLtv5tPgty8WFZYfsS6Z+yrnHVnk87u5zV803EPnihjMiONt+FV7NaF6vU
 YKlHbldesCNAGMhmtfpmOyltVce46MTVn1u4gIPXQ869Fk+bA9hqadKyT2PU5j9lYh6RRn
 Pc+1tyD4A2EQb3ElhrAaTZyWJyXQWeyR5FZqO5TtvyIk6Xr0LWDAd5qj71/m/tnkWjqLS2
 KQOraYJTvD9zh8pByggjsCcTHXM8e2kNwuRdR6UlJv+r9TfTufBQfec2NiCXChKE6o21N7
 Myr/acXYv8NBE1aO9tbZcZZHFqhUWWa6WZ185N7TcQ7/uDDBkjMjn+jsloDg
X-ME-Proxy: <xmx:kZAfa_R10-4aG-pPpxjgWyxq88GFg-erJUxlNKHDC5rzghIl-IXQYg>
 <xmx:kZAfa3jBtYNSPJDaPxTsFXG1kCx2KcvQQIvAa1W4JpIRdfincLciOw>
 <xmx:kZAfa2kQif05EqQtoC69QV8V5bGHOtzokYQPZ9p7zVvCtZuwE13tZg>
 <xmx:kZAfa6snBM5WPeLCyx0BwtS7fDE5frvuhTvf5qdmyq5GJSAw29tp-w>
 <xmx:kpAfa2-W5uyGGrbXPS6KO0XLaTK3bn333iiyNaMsVPAiqy8Yrko0HJcm>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 01:45:35 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Simon Xue <xxm@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 dri-devel@lists.freedesktop.org
Subject: Re: RK3568 NPU: what triggers the CNA weight-fetch DMA after the
 executer engages? (mainline rocket vs vendor rknpu)
Date: Mon, 14 Dec 2026 19:45:12 +1300
Message-ID: <20261214064506.reply-rk356x-amount@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120112754.1400099-1-midgy971@gmail.com>
References: <20260721230746.175786-1-midgy971@gmail.com>
 <20261120112754.1400099-1-midgy971@gmail.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Midgy,

It is PC_REGISTER_AMOUNTS. RK3588 and RK3576 count the command stream in
pairs of 64-bit entries, hence rocket's (n + 1) / 2 - 1. RK356x counts
single entries (vendor: pc_data_amount_scale = 1 on rk356x; its rk3566
tasks chain with 0x48 for 73 entries). With the pair count the PC fetches
half of each task, so CMAC/DPU/RDMA setup and the final OP_EN never
arrive and the CNA never fetches weights: your wt_rd = 0, dt_wr = 0.

On a TaishanPi 1M (RK3566, 2 GiB) with your v4, that change alone took
the vendor rk3566 1x1 conv from a 524 ms timeout to 0.6 ms, 2048/2048
correct, 20/20 repeats.

Correct values also need CMAC enabled: 0x81 = 0x1f as the vendor writes
it (Mesa's RK3588 0x1d gives wrong outputs) plus the CMAC writes at
0x2004/0x200c. That is Mesa's side.

I also dropped the probe-time SCMI kick to 1 GHz: the vendor rk356x OPP
table has 1 GHz disabled, and the NPU runs fine at the 200 MHz from
assigned-clocks.

With both changes and 12 Mesa commits, MobileNetV1 int8 runs through
Teflon: top-5 identical to the CPU, 20 ms vs 110 ms on the CPU, runtime
PM stable. Only tested on 2 GiB, so nothing about the >4 GiB MMU case.

The two patches follow as replies, on top of your v4. It is your series,
so I'd suggest folding them into v5 with

  Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
  Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>

I can test v5 on the 1M and send the Mesa side as a separate MR after.

Mesa branch (on top of your Mesa commits):
  https://github.com/gahingwoo/mesa-rk3576/tree/rk356x-teflon
Board logs, per-arm parameters and results:
  https://github.com/gahingwoo/linux-rockchip-npu/tree/main/board-logs/r525-tspi1m-rk356x-npu
  https://github.com/gahingwoo/linux-rockchip-npu/tree/main/board-logs/r527-tspi1m-rk356x-mobilenet

Jiaxing
