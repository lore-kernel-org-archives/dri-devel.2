Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4208D606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=TPljZa90;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ealbhyHt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BF0F10E3E6;
	Fri, 11 Dec 2026 13:01:37 +0000 (UTC)
X-Greylist: delayed 440 seconds by postgrey-1.36 at gabe;
 Fri, 11 Dec 2026 13:01:25 UTC
Received: from flow-a3-smtp.messagingengine.com
 (flow-a3-smtp.messagingengine.com [103.168.172.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D77C410E959
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:01:25 +0000 (UTC)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
 by mailflow.phl.internal (Postfix) with ESMTP id 2A78A1381698
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:54:04 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
 by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 07:54:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796993638;
 x=1796997238; bh=U87JeSYm2WDrrSN/NNy4m1mrr+9ynOM+oE/FffObNjA=; b=
 TPljZa90HspCHNDfxHd9b+JTBTgJLpHYg5JrTzcoGKm10PbJt8W4ZWDo1e8SfeSk
 WKvhEiBsoziZfUZ4b4M7DHBcy7Ke76upxvL947mApgQjtPK8/I4W4QrIzjZ90o+M
 lGxB4XJHYlOq0OoxDnqBn/N6hsNct5UT3lWYNc3Fx9SLlYO2Q5+fCvtkF4c65RcJ
 HfNzAUUSLBWylFdhn5RrRv0qyaDO7UkBjt3rkE08gMMyexprQlAMeEeVtOTTHw2y
 IIjZQEXBTE275txB1ZfdWvFRWg1c6IVwf8cEEa/hReTGOO80jl42UHjf82jhEjQb
 eluQp69GUAcNIFMrO1tYOQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796993638; x=
 1796997238; bh=U87JeSYm2WDrrSN/NNy4m1mrr+9ynOM+oE/FffObNjA=; b=e
 albhyHt8tojwXqRj7UsVUfIkrV1FK5NL06yJ31Wz+I5mHZWJNohyO4i38QeBlCAz
 kh+f8t3+ZlsxXA59Iow6TAHtjxJmBlEbYpBXyUklgWjKIlxIWB4EmmKgB8VpsWS8
 KFscekLr+6Q46aCy3vTIYg/tnq/SWk6A6lBIUmRSRjv/CsYXbZmmOzoJHuZ4nCpz
 3U3NFlIk1IqRhEBHIvuilhPWvakX70cWiNeHIV9ac/lQaG65NHsFNmdBzFMt3QI+
 WfgDSMmrBrN0u4CiSHdr2eKw8Wgq2rsHqaAjkPAzhWLP155wQ+/cngjeQBmPL7aZ
 WnzF/1cWR9vEZc6U0ep8w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796993638; d=glider.be;
 mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm1:rsa-sha256:pS9GoolH1ewZA7nfegTe4c+XEquuDeQ8nWLsZgXPenJzLaI
 sSjpTIGBh8gKFJM5NB+bi1QN0F50O973UapRQW7ZuIZyVISq57IOBFEeeNuFY+es
 WNtWJjIWMvGkcZjZ15Mj6GZnaGOWSu24a3qXTo/YMdFO/5QodOQPItsiZG9/QXdr
 hpi85wAoR1RWbwYeEQ863tU4XJaBu1S+1vHmpaj6VTDwUlj/4fdODPukXdGDnV01
 ed5+xzsKaZP6ZRgivh2LTZdexoHh76JPzkLAIGQj5vssrG9ey4L9FNj200dSkA23
 fHGp2Ec3fBas5crGh7hT/AWWXDC1rpUabM5qHvA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:c5fFwbooCK3M4+nJ2broKPsvSAXjM9yX30R3LoT6rvk=:IQr615sSH/M0GEZuDt0Lbeh0ZEb4L8PtbXlyjzjUiXA=;
X-ME-Sender: <xms:YPIba9EABGNwP8j3Cb1uqz1Vh6jYD9eFTHM8blWMIrzxlUHXM2w2UQ>
 <xme:YPIba9Lyqpv1NlR6ryp0BVMHIdzYvoJlEltUmqOhltecVeTFR2keJqp0UCLYBeoYG
 mZ1wKP-jJ9RPXZC9e5rtwBFShwUZgF_GY1HVJtLXH1eZWk4LbNcqPfb>
X-ME-Proxy-Cause: dmFkZTFedg54rDIKZitiT4RrU5U4DBdqaqSOC8spjMiMsJX/ULJuG+RBjpKwBt1cEPIPj9
 izmMnYwDpbLNir8rvO0OlWZMnFRUa8JsH+SOkX6PVPvVlCesS+e8gHZLbMTSWTAVGxAjsA
 TINx7T2cRS1fZ0Pcjk9RpHrvz/oXPUEgOzrSox3fvIwLa+mF4AtBQF1oVFKCxc/ssGxzJ6
 j+1SKk9g5KovHNAWnbB41xaDFroUpZ5nAqlFJyhl6x7EOLQwrO4LthMy0YHumNY+TumkcA
 aD3Ezovj6pg6rtGRcGrEFaCISsmRoTe9a5GNm1q+uNolVQs2kwqlP6Ts0AIm7LtDj/UuRh
 kTrAjYYNB0wo17Eo4hbyBD4eIQbqTdXNzORm2U6IVrLtAKsR9wliQnKcX5WzYypreMX3pS
 gP8uGcFfCp4nHlz4/RjLOnhcaYoRhwmeql5kxCBe2lUbMkYcY0wBhs1i3ffTSrgAwxoEu8
 n2qXQihU5jzjY6x7c+MBgV7YtY66d2f+ZliETkk/tefD/mGh9PNqNTqm0Cj6TvV47pYFZi
 Y5+5ibbcu4m04ywIotsDkr3fkYid12TPQOsVBfd5ZHgz5GuDOvsMyRqHJpE73f8cYT4QL4
 /QOQR8Fu/iGMrEkTmK2+C3r/MG2s0KF6DYZQvb2HUMc4Uf2s4FC06O6QYTBA
X-ME-Proxy: <xmx:Y_Iba4_-LeCOoO8K2fLFkMkAoNPJb6lZZ8bDhWi9pINuj47FTOo7Ig>
 <xmx:Y_Iba7a1w5Y1UQLG58IUrTpdjk_jYHrCBUgXfo_JOVV-yZDaex5SIg>
 <xmx:Y_Iba0qVHWtFHSfgZ6kuf56WuIdKVUVJ0_OhqDj6g-Jxfi88eLxRUQ>
 <xmx:Y_IbazaoGZndqQbKVrRJYhgbYdk92nzulYXR7gD4BHNfRwTDWSASTw>
 <xmx:ZvIba_At1qBdE4vZi3Az5qO-P_TKbMMe9vW-ZjZ4poZ5BchkyYVClCPD>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
 id C9C37F8009C; Fri, 11 Dec 2026 07:53:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AfuSB-0dpbLV
Date: Fri, 11 Dec 2026 13:53:32 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Alessio Belle" <Alessio.Belle@imgtec.com>
Cc: "Luigi Santivetti" <Luigi.Santivetti@imgtec.com>,
 "Rob Herring" <robh@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>,
 "anh.nguyen.pv@renesas.com" <anh.nguyen.pv@renesas.com>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 "Simona Vetter" <simona@ffwll.ch>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>,
 "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Maxime Ripard" <mripard@kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>,
 "airlied@gmail.com" <airlied@gmail.com>
Message-Id: <f62f5b24-0c7a-4738-b765-eb2b67d01d96@app.fastmail.com>
In-Reply-To: <a8021430d156c9f64d2fa058dc3a8bdad878146c.camel@imgtec.com>
References: <cover.1789028076.git.geert+renesas@glider.be>
 <2eb9d054023049e1aa282c141981a39de4d4abe6.1789028076.git.geert+renesas@glider.be>
 <a8021430d156c9f64d2fa058dc3a8bdad878146c.camel@imgtec.com>
Subject: Re: [PATCH/RFC 3/3] arm64: dts: renesas: r8a779h0: Add GPU node
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alessio,

On Fri, Dec 11, 2026, at 13:16, Alessio Belle wrote:
> On Thu, 2026-09-10 at 10:19 +0200, Geert Uytterhoeven wrote:
>> Add a device node for the Imagination Technologies IMG BXS-4-64 GPU.
>> 
>> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
>> ---
>> TI K3 J721s2 uses the same GPU, and firmware is available in upstream
>> linux-firmware.  The firmware is loaded, but fails to boot:
>> 
>>     powervr fd000000.gpu: [drm] loaded firmware powervr/rogue_36.53.104.796_v1.fw
>>     powervr fd000000.gpu: [drm] FW version v1.1 (build 6976702 OS)
>>     powervr fd000000.gpu: [drm] *ERROR* Firmware failed to boot
>
> Sorry it took a while to come back to this one. The DDK port for this platform
> used by Yocto ([1]) does the equivalent of adding this to
> rogue_axi_ace_list_init() (typo in function name), that gets the GPU working:
>
>     reg_val |=
>         ROGUE_CR_AXI_ACE_LITE_CONFIGURATION_DISABLE_COHERENT_WRITE_EN |
>         ROGUE_CR_AXI_ACE_LITE_CONFIGURATION_DISABLE_COHERENT_READ_EN;
>
> The GPU register has a similar bit for WRITELINEUNIQUE that is not set, plus a
> couple fields for AxCACHE_NON_SNOOPING that are instead set in the DDK port but
> that don't seem to matter (?).
>
> Now, the device tree reports dma-noncoherent for the GPU, which the driver

You mean for the GIC? That's the only device marked dma-noncoherent.

> translates to uncached writecombine CPU mappings.
>
> Is this combination, uncached wc + AXI coherent accesses disabled, what you
> would expect here? Is the second part due to some non-standard or custom
> integration of ACE Lite, given that other platforms don't seem to need it?

Sorry, no idea here.

>> --- a/arch/arm64/boot/dts/renesas/r8a779h0.dtsi
>> +++ b/arch/arm64/boot/dts/renesas/r8a779h0.dtsi
>> @@ -1873,6 +1873,27 @@ its: msi-controller@40000 {
>>  			};
>>  		};
>>  
>> +		gsx: gpu@fd000000 {
>> +			compatible = "renesas,r8a779h0-gpu",
>> +				     "img,img-bxs-4-64", "img,img-rogue";
>> +			reg = <0 0xfd000000 0 0x800000>;
>> +			interrupts = <GIC_SPI 464 IRQ_TYPE_LEVEL_HIGH>,
>> +				     <GIC_SPI 465 IRQ_TYPE_LEVEL_HIGH>,
>> +				     <GIC_SPI 466 IRQ_TYPE_LEVEL_HIGH>,
>> +				     <GIC_SPI 467 IRQ_TYPE_LEVEL_HIGH>,
>> +				     <GIC_SPI 468 IRQ_TYPE_LEVEL_HIGH>,
>> +				     <GIC_SPI 469 IRQ_TYPE_LEVEL_HIGH>,
>> +				     <GIC_SPI 470 IRQ_TYPE_LEVEL_HIGH>,
>> +				     <GIC_SPI 471 IRQ_TYPE_LEVEL_HIGH>;
>> +			clocks = <&cpg CPG_MOD 0>;
>
> DTB check passes but you might still want something like [2] for r8a779h0?

> [2] 
> https://lore.kernel.org/all/878q52vu4q.wl-kuninori.morimoto.gx@renesas.com/

Yes, I had added the missing clocks, else it wouldn't have gotten that far.
Thanks!

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
