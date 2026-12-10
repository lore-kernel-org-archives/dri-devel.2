Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E8C606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=QyzTEIFp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0903511318C;
	Fri, 11 Dec 2026 08:00:21 +0000 (UTC)
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com
 [209.85.160.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 527AF10E8CB
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:20:53 +0000 (UTC)
Received: by mail-oa1-f49.google.com with SMTP id
 586e51a60fabf-4cde045b023so474496fac.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 05:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=riscstar.com; s=google; t=1796908852; x=1797513652;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
 b=QyzTEIFpOjot0PC8I6vJ89HJBfgeimsok1Dj+KGqVMH4w/NlzGIDdJF4wNBFWAdw+4
 7YGvunT+TvRNVfZpQzaJyFleNTcV3cBS8hjWBomVLGO2BOBVcNiJ7B3q8njIhh7OVzcq
 ITeOLNKxK4ImJ8b6KtYUk2TiEYhMiBrz00pW5gae13i0uH0kjpo7mnJ/h/QnoXhe60Hm
 BLVE0rASOtrtzkxOng51RY3jgiZi5y10EyPts1p/B8Fx87Dl1jMp31SooZLqW2EP0ptT
 yi/tCUtCf32N9/T3iriWNaNAp75KeXgkWU6AfiUQFsfICPA9rVXz7E4AIXjPL5rVbqTx
 oz0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796908852; x=1797513652;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
 b=EIU8kf/8C1Ve3Irt/+eGUMkVicGrFvxRSq3wi1YBK60qvuSbVnCA14KlJ+6SDv9CoP
 ABjCY1yO1gOddQDva9HHcy0WaV9stSIXCYkWtaJtnafaHTf1LcD7MManpFYFoHwTt4fc
 IRlRAo+CvrFyTNlYnWq2QnW9rMI8CmJm3A0EXN6QFRdbpr9OP5tZqeQDAjH+gClMuJQk
 FpFKTZYeauYXw2OpCn+i/H2Ta0ko/wn6Z3OqGoIjvLVSfo5FQFUMZz6AyEjWBAcfhyc/
 LYO5pIaeMZRiPIsN2FFfo/9nnJVYJfKren1C9FD7A1MaMCJZWtSHIKzWgfOvs1GrbSQE
 YmWA==
X-Forwarded-Encrypted: i=1;
 AL+hErEpRwgOvzu95YHT9pXL8KkvbpjDLhcQXgfxwCHq5m+SgXX489NnteddphfZ2pLPqcQO9rmUf3Wxqvo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8hwykq9WiWSEGXpSnLNCvCD2PX1CDOlXJYr+MlKTntTa1HT/4V
 fGh44JKj4NhPLyzvQbou0LtDIoJm+N/0k3lohdroSMcnCeJE9XRN1yIsmep4q5TZhBY=
X-Gm-Gg: AZFdTZeC4BYugaALOxgfSPqt1/CxsT58aPAaKzeuvl5vswswYi8Vwz7V03KcurJipB0
 ZzhFgC2DqmLdoubtYrKVPUEINI6Di2jc291p+oLEec1kOc3Q3vbUnrAoWC2eCk+hVDb8GsNXVC/
 rqjd/BT9OnhXi4JALa0Wt2Duka8Suab78CcrnwhR+B61tor04Zrxef4lCBHSZpMryf/32FeDIpS
 csr2Ftx66e+JO+PSNB1plDO04bbiSXYdyWd6D+VKfSGyNpyD8XHO3XaB8qH47W420noi+wkV/S2
 2v4rs2UwX+qHVsh20QJuWRkDecZIftR+QD0RN8FL7nnb1ZFcX18o4HNzBpXo0RarfxnkoME9Duk
 ydtgP3pAu6QG891z/fAkawwiGqgLQWAOKX/v77rNJflW3yiL8ev+tYfTYlduyr+MsBxqvX0B4Gr
 kou+3LzPwehzdFz1eOQtBmk8nZhAGBSTCXH3663FVDhRPuV11mN9N6f4JVDMgiJerbnKweD+/1M
 A1wHcAxTwbRAnGS124+uulKegWsxOmmpe4YhFEno9U7hrD/szV7wveGTeK+UKHlnTfD7ZcrZMB+
 oSByFD7GVOYJlb8eo2gsToSxsioLRaRd
X-Received: by 2002:a05:6808:50ac:b0:577:28d8:2882 with SMTP id
 5614622812f47-57f93ebeb7amr4976363b6e.48.1796908852392; 
 Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c064da7esm4302799fac.9.2026.12.10.05.20.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Message-ID: <9025bd05-1f54-4f6d-a1a4-561c947e8201@riscstar.com>
Date: Thu, 10 Dec 2026 07:20:49 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init()
 for pre-allocated context
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Alex Elder <elder@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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

On 12/9/26 1:24 PM, Mukesh Ojha wrote:
> Signed-off-by: Alex Elder<elder@riscstar.com>

https://lore.kernel.org/all/bbadc472-655f-442f-86fd-9d56ff84abfc@ieee.org/

I wrote the wrong thing here.  Please change this to:

Reviewed-by: Alex Elder <elder@riscstar.com>
