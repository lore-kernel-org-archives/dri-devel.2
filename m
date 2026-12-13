Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E238606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 02:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=CH72r/LM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDD7910E0DF;
	Sun, 13 Dec 2026 02:24:27 +0000 (UTC)
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4124410E0DF;
 Sun, 13 Dec 2026 02:24:21 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jn6ZV28pfz8vVW;
 Sun, 13 Dec 2026 03:24:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797128658;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=B1UeQk52sqiBp2uTJ2o130gq8uzlktxO57RHS+3CnAo=;
 b=CH72r/LMCb7Mc1IlxC2Ww5ICsKiO2yp7W5K3uWe3Ef0VPoQKE3Sn27ffilLaWZxa2iEkTZ
 fjYhTKQii7Cr8IOuqzdHmIplP6P9197e8q4vYs5a4dazLEIY6Ya1M5jmDAOaNFMdvMZEZ4
 R1Cas3oUD36LasHbj4n2GwRt3mzQ6fWjAqxboomXH+WEvYRxcUnZeGo01P38l9NLAQV3Pq
 QjyZcF4R8kzzbPdNpqPxasCgdV9+g+RTxprSqI80PCD9hZG7bl7DLSS8tSR0pJRxRYZtsN
 V6pCwFBtX5rcc8EWeciUYUxSrQDKsHm3YgNSIzSY+bmuHBRwPYn5dio11f44EA==
Message-ID: <0dac2200-2129-40ee-9079-f6aa19e45d58@mailbox.org>
Date: Sun, 13 Dec 2026 02:10:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH/RFC 3/3] arm64: dts: renesas: r8a779h0: Add GPU node
To: Alessio Belle <Alessio.Belle@imgtec.com>,
 "geert+renesas@glider.be" <geert+renesas@glider.be>
Cc: Luigi Santivetti <Luigi.Santivetti@imgtec.com>,
 "robh@kernel.org" <robh@kernel.org>,
 "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "anh.nguyen.pv@renesas.com" <anh.nguyen.pv@renesas.com>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 "simona@ffwll.ch" <simona@ffwll.ch>,
 "marek.vasut+renesas@mailbox.org" <marek.vasut+renesas@mailbox.org>,
 "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "conor+dt@kernel.org" <conor+dt@kernel.org>,
 "mripard@kernel.org" <mripard@kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "kuninori.morimoto.gx@renesas.com" <kuninori.morimoto.gx@renesas.com>,
 "airlied@gmail.com" <airlied@gmail.com>
References: <cover.1789028076.git.geert+renesas@glider.be>
 <2eb9d054023049e1aa282c141981a39de4d4abe6.1789028076.git.geert+renesas@glider.be>
 <a8021430d156c9f64d2fa058dc3a8bdad878146c.camel@imgtec.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <a8021430d156c9f64d2fa058dc3a8bdad878146c.camel@imgtec.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: babd46956d27e6c5053
X-MBO-RS-META: eiudxxagb3oe5xqrzz5hji97ktkxetfs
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 1:16 PM, Alessio Belle wrote:

Hello everyone,

> On Thu, 2026-09-10 at 10:19 +0200, Geert Uytterhoeven wrote:
>> Add a device node for the Imagination Technologies IMG BXS-4-64 GPU.
>>
>> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
>> ---
>> TI K3 J721s2 uses the same GPU, and firmware is available in upstream
>> linux-firmware.  The firmware is loaded, but fails to boot:
>>
>>      powervr fd000000.gpu: [drm] loaded firmware powervr/rogue_36.53.104.796_v1.fw
>>      powervr fd000000.gpu: [drm] FW version v1.1 (build 6976702 OS)
>>      powervr fd000000.gpu: [drm] *ERROR* Firmware failed to boot
> 
> Sorry it took a while to come back to this one. The DDK port for this platform
> used by Yocto ([1]) does the equivalent of adding this to
> rogue_axi_ace_list_init() (typo in function name), that gets the GPU working:
> 
>      reg_val |=
>          ROGUE_CR_AXI_ACE_LITE_CONFIGURATION_DISABLE_COHERENT_WRITE_EN |
>          ROGUE_CR_AXI_ACE_LITE_CONFIGURATION_DISABLE_COHERENT_READ_EN;

I can confirm this does allow the firmware to be loaded.

I'll try to find out why this is necessary on this hardware.

-- 
Best regards,
Marek Vasut
