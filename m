Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3EC606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSBki6bw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 481BA10EADC;
	Wed, 23 Dec 2026 00:52:42 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DB1110E6BA
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 00:52:36 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1c00498b961so2207285c88.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797987155; x=1798591955; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qagTdhzBeUh0DkayaTQAmQ4jt6iBP8wncpezAZWY4oQ=;
 b=SSBki6bw8QHcDrRNxyJsLllTd7Bh1IVLs5CWsMFJinb3Pri3T7/gNvoXFIpSvHoRuJ
 EYgMxwi2MTG8LF46j//a+wen9/XNP781ClsJUNLxhbZbEHEhUuPOgHbUlGDpC7NLzqSj
 UDokTJ2S+cSthPAjcgPBRy6sDr79JkJRSvvLWfrVB90pNKoV3FJVyg+9PLKcSVGDO3cw
 azd/5FPLnSejiWop/b8Sr8ZTfzwvf7xdiKTVwL66/67s45Da/wgagynedz+OHlfxBhHT
 kAjVLCIegzs8DVctp9kzO78y0s8mcEvhhB4h716LaeRm1x61cSVuFQMTHEMe9vMJVsAl
 fUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797987155; x=1798591955;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qagTdhzBeUh0DkayaTQAmQ4jt6iBP8wncpezAZWY4oQ=;
 b=x86DCjho9v3/c3H8vQiHazb+lsdHKJgkLI2eo5Dp8QvLaV+XHqDMfpns3KvRYnB0cw
 m2m749EtdMkz/JZkfkSQPYgx3vr9vxCU03JcE495S4yXUQQ0xj5OGdGsb1wmpb6SfFBH
 TocBpNUawT6zkszSavqvRWaS6VGczTES3Ue/GHEPOZU/cZIxxDhufpHVjYHA54BX+sMz
 dMzLh8Jw57cYfNwKvvhCnWrteQvW3RsUypDBfMY5yVGle5iMgzzyVavRylpuo2hOsA7X
 vZJfbYe3Q3jxrwlVTP7ChAebdmBUZ+MwV7dAVcVZApsnneCFIJW+uW3kmwpQ+DymUP6l
 UOmw==
X-Gm-Message-State: AB4q+uGtx4aDSoI5aSQgeO7shVH6I28905686WiGGPx7zI18b5AvwyfD
 MQQvzdPdoiLuNvR6uodo7RypFJCBm4RhCGRKGXD1Z/2Ycvhupuoz8uwP
X-Gm-Gg: AZFdTZfvCb4oM4Ihe98VTGBrB2PWx8e6ybdH4lVfIr+8nVlsqYNO+qVluWeU+vii7zP
 8Q8c3tQYWgYfz479CT7RwPO/vS+O1XX6syDx+aR5Ni1Nwv5QVB9fa3q1KIA8lbcFLqCwBfjVAq7
 1OhpilLOkq0EZ/oJRf0uQj8Q2KUTYBvQUQTcBYxBWhNuyZOsR2MECI1y67DQ8aVXc0DX/2yJB77
 JDa6zaW94ajD+uxb7UzIz3C6GrFp1roZZHOnv2A5tIl4u7OV9MSkJlqKHnEzcp4Z+ANCaD12xer
 KwYQjDuzB7xmO9ktDM3jF5lp7i+4Gw2rqtQ7LO/P1J22VxnuI8/+S187N00MM9ueU4R02NHBJVz
 cHIN18ERH6GZWejrmcd4UoN9/lvByizOLKOfu5ch/8vW/XpWU4RD3YLs4+APazfUD+4xSxYj1Ze
 5daohBN/DiNqrBV3dN4CSNCaC2VsbIgtcX6RCHcfpx8iX0w6GAjH2p/pn7IMs2G9NQ1HWRiYtJf
 ltpPjDDTnv4w8P1Onf9iB+iXChaw0o66fxn/Xu0RibXgN1EnrDZnptCCjtREfcuBbvgwXyvGMji
 8OrlVzFEPCEEIPVd6lGNXVlGCKc2odHLrdMy5GNSwyJAWc85E9p3PRhTabWUdGXIdcGXk+U5iTA
 iL65vI5Kdecgr6fEQlmu97SV9VkHfEXKCoKcB0UFjfgmfh3Ixig==
X-Received: by 2002:a05:701a:695d:10b0:1c8:1442:3cbc with SMTP id
 a92af1059eb24-1c9b7db2855mr3935215c88.15.1797987155349; 
 Tue, 22 Dec 2026 16:52:35 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:5c70:4857:2193:507e?
 ([2600:8800:1aa1:b100:5c70:4857:2193:507e])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm39367145c88.10.2026.12.22.16.52.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 16:52:35 -0800 (PST)
Message-ID: <cf707888-8379-4302-ad37-db8fcf4530ed@gmail.com>
Date: Tue, 22 Dec 2026 17:52:34 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/vkms: Keep composition enabled for concurrent users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222175926.99863-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261222175926.99863-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aditya,

I retested v3 on drm-misc-next faad4f9ccddb with the same IGT runs as
before, against an unpatched build from the same base:

- writeback-fb-id,writeback-check-output on a fresh load: stock fails
  3/3 and stays broken until reload; v3 passes 3/3.
- full kms_writeback, 3 runs: stock fails writeback-check-output every
  time; v3 passes all 4 subtests (the 2 XRGB2101010 ones skip).
- CRC capture still works after writeback, and vkms unloads cleanly.

My Tested-by stands for v3.

Thanks,
Sidharth
