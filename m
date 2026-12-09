Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0C8606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPLiO8lx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F58C10E1DB;
	Wed,  9 Dec 2026 12:32:30 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86A0D10EA9B
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:32:23 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so6153135e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 04:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796819542; x=1797424342; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MDZkZicScC3u6/czLJkJr7uZKx5CVdsNcZK0x9pgj9o=;
 b=KPLiO8lx6SyLHuwkN0q9fMr5tmn/5HRDKBelcI5Vhar2KbXBNsQUVwp4acSVYSVNVf
 EUHbNR8lH3J82NIXl/G+igB7gGnj8A0/PWuNfS0aP1Vqt0fAyRYsVzeSRWpE9XofPj+V
 taz8JfBG7JWOfGv5LpCThWdOs9Ev+YFNa1GtF/Lm/7zS8IUQHg3D7cU63uBOF2PPWxq1
 +uQ/TxhsR7PIiMVC+3Uy3MLqDXVurdeGGgBzPFZaow6DQ7Ti5xbHT0GKDZg5WERSXevz
 nI7UQqxfDSJF8rF6ybKOL+3KL8+8FatJLXNNPh9FvSmzYpQCjp1LDwbwY5XWPqxet9dS
 fIsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796819542; x=1797424342;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MDZkZicScC3u6/czLJkJr7uZKx5CVdsNcZK0x9pgj9o=;
 b=nCt3qRJai/7fFVJssxkg7zBA/HBCp6GW9dq23WEUv89OcCMyrXrlfb6eXb7m0F6jYw
 0uITGJyPTH+WsRH5X2x11awzkAkDKgI5A3G+swBUopV34up9AmbAVx6I4b7vYfAEPI00
 pu8uWTtizDwdFYo4Nz2mGeo8GmqjSmEINlgr+ppaxQmfSvMTnKXfwM4N/LLJ3bJq/tbD
 D2/A+m2g+Z7dw2zQIWcjOYNyrIwjQ8rD84WWySzLhXspgNxCPQi6hyZ9dEiA+CBRvEkU
 e6qsJgJVNKeLJpf4k/wq3IX3UZmrNkZFgNZfYsKah1QsROuyFtRvykMhRAOqKauzg83B
 kcAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGHNBe9sl4NJhAlCcJZjaSY0rIiysqk+focMaJhkQ+CsqgtQigBg8OWupUI78o8D3mg85HhgGTpet0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+wPDg8nmVLaYWsBbjaN8ogb6h2tUNUpbcBrxIfN2GFcDzP48oM
 hUvPvkw3OIF5Za2iV2z0BGbqLOvpv5MEuFIuyJfKec95LXz1uvUjtII=
X-Gm-Gg: AZFdTZePOqnCqxpjBvOdbiLzF50i8ZXT93aNbG4ZM2KICouULBN+GO69Tv1M5PkbcYq
 PPTT80ftego4r6+v+uVTKP6DWAGfXmCMgxGi0gwBWcCJdTYYKAcHdCy5+BVcLfSn1gfxSs4l/JP
 b5iWWgQXukWT1V+8l1dAvz8kdZRRXB47LoJeyCsdVeCPfYXJBIDvUDj00etchY73SoxFcYl+qgS
 Ws7/SG2ZfblUKDiMv4gQ7EAvvonXm7HhjIVbUFf3eyFYXQWrAgOnrHXG+QPeGiWbF0tfTqLQ9fh
 QbFjMVVRrYhdfP55PLWww/Jw2X/myj06U3zbjW2MlTQbg+vlTsJ7RUu2Dg7YeYoZ7/0+3gSgrOF
 6n9rI2/YQIOfkPj+NSUaYxE4qlfBsLFfoauUaJOKjYF/gACfm6XpY3wQqq2BhkS6tNUqfA5AuiP
 cfpIOrfSxfbYNJUa+9MzDqV03l4Wdr2IIdiFOPiH5c4r+cozbUzwB1Pk49/9BCabrEAJxCeLBoK
 roeWwYkPJTZhc528Omq7fuK8FcD0ijn1fefIMkJ+rTs4orkuEuTwEKu1USNrWcBl09FfVpJYYtt
 gmFb0VrXBSYR3sysShOAJcjYi0Ke2xFAAfB7B64zf/kUzwqJkBFRQ3I1sGbGeKCppKVgmRNaHiE
 3gl2Tr8WS
X-Received: by 2002:a05:600c:3b04:b0:4bb:d24b:91da with SMTP id
 5b1f17b1804b1-4bc0ed66394mr47380795e9.33.1796819541479; 
 Wed, 09 Dec 2026 04:32:21 -0800 (PST)
Received: from ?IPV6:2001:b07:2ec:601d:4b26:1672:75c7:805a?
 ([2001:b07:2ec:601d:4b26:1672:75c7:805a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f2468cfsm47266095e9.5.2026.12.09.04.32.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 04:32:21 -0800 (PST)
Message-ID: <c4965e0c-c5e9-4cc1-aaf8-04423dd58fbc@gmail.com>
Date: Wed, 9 Dec 2026 13:32:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/msm: Add an helper to trigger recovery
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
 <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
 <20b83406-51b6-4c83-b3ea-325c6aca0f81@oss.qualcomm.com>
Content-Language: en-US
From: Anna Maniscalco <anna.maniscalco2000@gmail.com>
In-Reply-To: <20b83406-51b6-4c83-b3ea-325c6aca0f81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 10:04 AM, Konrad Dybcio wrote:
> On 12/5/26 5:01 PM, Anna Maniscalco wrote:
>> Move the code to reset the timer and queue recovery to an helper to make
>> a subsequent change cleaner.
>> ---
> No s-o-b?
Ah I forgot, it should be

Signed-off-by: Anna Maniscalco<anna.maniscalco2000@gmail.com>

Do I need to send a v5 to fix this or can it be added when it's pulled?

>
> Konrad


Best regards,
-- 
Anna Maniscalco <anna.maniscalco2000@gmail.com>

