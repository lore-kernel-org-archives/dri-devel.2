Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F27606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LMyc/ip
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AF4010E78A;
	Thu,  3 Dec 2026 14:47:35 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35F2310E527
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:47:29 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so9178526f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 06:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796309247; x=1796914047; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nERZNyOtd4TAgwOjupDuBPmOEVt7HHn4Y/rplsbC8/w=;
 b=0LMyc/ipr74VZEuKulIkiI+1HcaEt1++pV1RNBbtVfVYbTDUCooCxqJgS6W/MGr1YS
 7W8S+LwgBnSHzYvJfzwL2FQYYl+KyJBQ3TqzPwUEzQiFRkfWGZ4IlzGCzacqG1xtJKvl
 swevMJMKBvX/s2dPACIz5FbVmFRimqMbL5ahmoXjk1SX6UOhmTd27BfA/7dNgJJ7uRsr
 /LuQc4IOGhNzYPj+qNuODXcmzP46BH4LctUV1Fn6mZo/sAUGUnee8IKSAOzA9ND2o6ep
 dzJhnu4btoznr5GZpqadpO+XhsGw/b1WqMh7esaGAMD1VcNPRrxlgE9frNBh9Nu+OxIs
 CNQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796309247; x=1796914047;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nERZNyOtd4TAgwOjupDuBPmOEVt7HHn4Y/rplsbC8/w=;
 b=PXVv3DR9uCqzpSCiGnRXQVVkrrdV+ha/F8Tr+xvsLC4JPXv6+MaRujHrCKSjY/7IF5
 LGzl7oa+CGA4I0XqkL0j0PvyWDYjx4TPVi2e9q/ui6CSyxoh2IULsIEsYcWxw9bs05jS
 ZuBbyFqpo+p1tF0bjDtqysTxCrIwX6pddUpoPwelauk+NXEleI4B90LFe4iqZFBDqjDA
 2Or7LXH4h8bEj/bUb76CuNDFH0FX1pkb50pggEnodjCzrg5L1IN8VAblucEE/nGJaqT0
 ECwAgV7nY43XSkLWNnFea8pCL7sa45PEp06fI01w/cuwyWfPMHururoANa2T+7E8ef1S
 Wd8g==
X-Forwarded-Encrypted: i=1;
 AL+hErE7d8Qp0K6HqCHyIvsBxuuPrypCKxgnAnAnW+w9oUw2UbCuM5mG/vd+u5lLTwWEBhfqNeM2q7HDeKQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/7dja1DCYpFuzZKpP4CAcd1suM7Cg8pO8JAc6p04SHhMWo2U5s
 tFTAch6im4kQkKtRN2mpvK19rWSQl8zxJSMohzDY3VQkecCpupKf5ZA=
X-Gm-Gg: AZFdTZfkQIUw7nqbNBRUfVVwflOR6ofRpf3MHzlwi716FQzGFHzqIYL6zJNBp2Tzpu3
 bTwx1ruhdWCbfQ9XzLjGve/6noxwGqz6wqpIsece2U+u/67plmupBLvaFpK+4ZPHO2GWmp3CGd7
 D9Te0eLMZHMRbDGoILF6Snp9sC/dOxY7pP7ySPZZLSpvSIu2M04SNA/TtDzNdjhcjGQ5wa35bHj
 JeSeutgYkdP7KRiTCi2Qne79NsnhXccA2Yemt7AGu65WT7dNTDd8J+/faMIaIzdQG8SAiXpapeQ
 JQekF8lS5llj83RVDfQyRTsIOVHDZmO6YSfgNfOTOaad1HeJrYWsAXzuV3flbWiehr3mlzUZQa7
 8fRZKeRKdixYpOlnQBikHsxkd+tnNg11T86jnwmeOpgQq1LIzcrIWytwdupZ3EoV1le/BQlpWug
 bLul6PJip1bumXzCF031lwnONDUnylF3WwOCK2DzVV7X92SxKpn258EcqN5aOtp9EhUOUjJ3E6b
 63iDMbP1wcMVbH4K5yHZP+0Je4Z/IKXLPj7HKp2Kuk0ydFR6nMt5iqE2gQ7LEc8/ujLt5UxC5Q9
 NXM1rkyARdqT2aUEzPAAIG4sDhYH0D6GyNCJz4960zGsPHh+/zcZchlvYQS42DWsDK+KR6AbulJ
 y3wsu1Q==
X-Received: by 2002:a05:600c:46cb:b0:4bb:e7b4:31e5 with SMTP id
 5b1f17b1804b1-4bbe7b432cfmr5832695e9.9.1796309247173; 
 Thu, 03 Dec 2026 06:47:27 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm122984675e9.11.2026.12.03.06.47.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 06:47:25 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: chaoyi.chen@rock-chips.com
Cc: Laurent.pinchart@ideasonboard.com, airlied@gmail.com, conor+dt@kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 gianfranco.mariotti94@gmail.com, heiko@sntech.de,
 hero.huang@rock-chips.com, jernej.skrabec@gmail.com, krzk+dt@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org, luca.ceresoli@bootlin.com,
 lumag@kernel.org, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 neil.armstrong@linaro.org, rfoss@kernel.org, robh@kernel.org,
 simona@ffwll.ch, tzimmermann@suse.de, zhibin.huang@rock-chips.com
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Date: Thu,  3 Dec 2026 15:46:40 +0100
Message-Id: <20261203144640.22758-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <438f9a5e-b962-44d4-9618-349c5933bc49@rock-chips.com>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
 <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
 <438f9a5e-b962-44d4-9618-349c5933bc49@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaoyi,

Thanks for the review.

On Thu, Dec 03, 2026 at 04:17:52PM +0800, Chaoyi Chen wrote:
> > +	regmap_write(rk628->regmap, CRU_GPLL_CON0, 0xffff701d);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_MODE_CON00, 0xffff0004);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0080);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0083);
> > +	regmap_write(rk628->regmap, CRU_CPLL_CON0, 0xffff3063);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_MODE_CON00, 0xffff0005);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0003);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff000b);
> > +	regmap_write(rk628->regmap, CRU_GPLL_CON0, 0xffff1028);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff008b);
> > +	regmap_write(rk628->regmap, CRU_CPLL_CON0, 0xffff1063);
> > +	usleep_range(1000, 1500);
> > +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff000b);
> > +}
>
> Add some comment for these config?
>
> https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/misc/rk628/rk628_cru.c

Will do in v2, thank you for the develop-6.12 pointer, I will document
the glitch-free GPLL/CPLL/pclk_logic ramp sequence (and add the 1 ms
settle delay after switching CPLL to normal mode).

> > +	regmap_read_poll_timeout(rk628->regmap, CRU_CPLL_CON1, val,
> > +				 val & PLL_LOCK, 200, 10000);
> > +}
>
> It would be better to check this return value and print a message if
> it fails.

Agreed, I will check the return value and log an error via dev_err() on
timeout in v2.

> > +static void rk628_post_process_csc(struct rk628 *rk628)
> > +{
> > +	/* BT.709 limited-range YCbCr -> full-range RGB (10-bit fixed point) */
> > +	static const s16 y2r_bt709[3][3] = {
> > +		{ 1196,    0, 1841 },
> > +		{ 1196, -219, -547 },
> > +		{ 1196, 2169,    0 },
> > +	};
>
> Isn't 13-bit used here?
>
> https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/misc/rk628/rk628_post_process.c#L1556

Fair point, the comment was referring to the 10 fractional bits (1.0 =
1024), whereas the RK628F CSC coefficients themselves are 13-bit signed
Q3.10 (CSC_13BIT_DEPTH / CSC_BT709L_13BIT). Re-checking
rockchip_calc_post_csc() also caught a small rounding difference in the
DC offset vector ({ -995, 308, -1159 }); I will update both the comment
and y2r_bt709_dc[] in v2.

> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 3, -1);
> > +	if (ep) {
> > +		of_node_put(ep);
> > +		return dev_err_probe(dev, -EOPNOTSUPP,
> > +				     "HDMI TX output on port@3 is not supported\n");
> > +	}
>
> Missing of_node_put(ep) here.
>
> > +
> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 4, -1);
> > +	if (ep) {
> > +		of_node_put(ep);
> > +		return dev_err_probe(dev, -EOPNOTSUPP,
> > +				     "parallel RGB/BT.1120 on port@4 is not supported\n");
> > +	}
> > +
>
> Ditto.
>
> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 1, -1);
> > +	if (ep) {
> > +		bool has_data_lanes = of_property_present(ep, "data-lanes");
> > +
> > +		of_node_put(ep);
> > +		if (has_data_lanes)
> > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > +					     "only LVDS output is supported on port@1\n");
> > +	}
>
> Ditto.
>
> > +
> > +	ep = of_graph_get_endpoint_by_regs(dev->of_node, 2, -1);
> > +	if (ep) {
> > +		bool has_data_lanes = of_property_present(ep, "data-lanes");
> > +
> > +		of_node_put(ep);
> > +		if (has_data_lanes)
> > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > +					     "only LVDS output is supported on port@2\n");
> > +	}
> > +
>
> Ditto.

In those four blocks of_node_put(ep) was already called inside the
if (ep) branch (so when execution continues past the brace, ep is either
NULL or already released), unlike port@0 above which used if (!ep). To
make this much cleaner and less error-prone to read, I will switch
rk628_parse_dt() to scoped __free(device_node) cleanup in v2.

Best regards,
Gianfranco
