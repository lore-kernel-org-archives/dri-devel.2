Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50827606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsMaGhzl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2ADE10E197;
	Sat, 12 Dec 2026 10:04:14 +0000 (UTC)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD34210E321
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 10:04:08 +0000 (UTC)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so807032b3a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 02:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797069848; x=1797674648; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
 b=xsMaGhzlujceejjSBN59Wza7i5K+/qfPjA1e5wWCF4oMdGk+EdnWv2IOkgX3Wem53A
 3P/7jPEKO5GdqgS8lNYLk/Fdliy9SxW4ZI1QluKQ3ncBwNk2v1VhAwr7vgEF5LLACMzR
 BoILCz0Wav6ZD/0CP4hzldvwnPIc6ZGzPAvuK8pzzotfm9F7aHBVKHehdfg+9XswRQ8a
 0n4L0mStFibSgqBmKjOFsgVqJU3lEHHBbwCtk2++RjYOdn3tOlZq4bsCiYyteRhmTedL
 +dumi539Pn7byUhhjBSsygqEx10WM6L/lgpBJQjDukeg4El4RJnqCdnLU/dbEcAjdZV5
 Pk1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797069848; x=1797674648;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZQjZlZMHkJ/iFeewCtUvr5pRJfb5ILPjN3RPqskAbp0=;
 b=I5u1wD9qUgFokpKwk0lvTB22/89VwCoyiqieqSBUIioqspoWoNXGQatGYCA060loZQ
 g2FYpitB+3XfJQBMSHeuEeQnbgv9FvWTDr2t0Q6u0fBo8+YqfYyModM+IVVOfagmvqHV
 fEIwvafM3VyOh43vw3CnvgGiNwI/CsLMHPLGz+PVO5M0v+pFmy9pRniOQ/h7/YZZWTXJ
 WtvmCzpcFcbbVRCks6KqdqzdaTPfVwR2MoLZJDu1XHT0RmHXcmVo3P0tV5dk9Iud2shM
 OtszM4d8gc5YAfP8bVom/m9ul4v24iZ5JwSTZ2vCjyn+19tL7aE7FSBn1ueS4yn1pyp3
 uYFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHB1BUD/E2zpbVK3+TuPGGRpPh7EU6yxVHj+61sO2VVn/a1/yQ5zGaPlYmi79nYbs57CJ7pbm/rTgA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE3b/ZqkLaUOmC+q2JCq4kn5meqcIt1LwwVIwOVjkibs8DM3PYZ
 ZzBg0cZb8pDIsL4L/3KGVCHfh9hbZqnLmsj70TcYvL4FooETM6LzS+w=
X-Gm-Gg: AZFdTZdgUd5TkSkj79zgKQ/tUxTNjAr93C8X0SmFZSp0ERRMQQnB6TdH3/kUOClBCMG
 7rc/KHm6PvvOe9ZcPXitvgKWMZHQTzR0P8lKnVQInSOshVxWtioRzU+QALKJY4IbJyYAH/AedS4
 DuoCxGDrCo9iVaPBFgCUXOnAGrUyqFuqBm5WTui2O2q5Qpev6AaxsdE9oN5Cqo2qoPwvzNvNdIF
 If9i93FzjY/+9b4IEH7TWfv+dI847lse5/nKK4P3RE+WDr9F2RMeiizgjOOtOf/H79SX8EjxT7q
 qvvEJoVl/06fdUXLleFam4naAHMBCwRMFC/SMDONv492hveEyGJuP99y4s4fcdAl8pcUUDp5+6R
 WIdlf2XENtgm5EHIJVaMWyKpKUU5oCi8cs5S+RwjODdxZn3LSLxUV3bgfXcN9OGkeEAKxpd2j7p
 WoWkAb5TlpUhy5uscbzDDEICUlkGV8a7zpKYK9KCf9QJGs5doWiLUxLMdDqrY/Sm3mRsQcMvOtm
 QWhEIhTppGfGLqoJFy1AnsKk33NwSOWe65jBmkgnFZOWKgNg6y85FRgEidoVYpyDtMZSQfyLWQD
 Mp7bAr/heUoy9OBdY49GeLvQ9WhuX17txB1mQz12ays18wdmWVXxzfD0Oku0feg=
X-Received: by 2002:a05:6a00:1d0f:b0:89f:3447:2ddd with SMTP id
 d2e1a72fcca58-8e93e02af69mr1279032b3a.30.1797069848154; 
 Sat, 12 Dec 2026 02:04:08 -0800 (PST)
Received: from [10.1.1.198] ([71.212.222.246])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea06664e78sm357366b3a.5.2026.12.12.02.04.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 02:04:07 -0800 (PST)
Message-ID: <170f5197-775b-421c-99ec-a14a483c56de@gmail.com>
Date: Sat, 12 Dec 2026 02:04:06 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev,
 Thorsten Leemhuis <regressions@leemhuis.info>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
 <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
Content-Language: en-US
From: Burke Cates <burke.cates@gmail.com>
In-Reply-To: <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06/12/2026 03:20, Dmitry Baryshkov wrote:
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Hi Dmitry,

Thanks for the review. I see it landed in msm-next. Any chance it could go into msm-fixes for 7.4 as well, since it fixes a regression from 7.4-rc1?

Thanks,
Burke
