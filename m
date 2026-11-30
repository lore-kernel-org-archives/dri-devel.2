Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B291A606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qM3xxvG9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DF2610F2D1;
	Mon, 30 Nov 2026 17:32:14 +0000 (UTC)
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com
 [209.85.219.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FD4A10F2D1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 17:32:08 +0000 (UTC)
Received: by mail-qv1-f51.google.com with SMTP id
 6a1803df08f44-92100b756b0so82321266d6.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796059927; x=1796664727; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0bkKz56uk8En1eADGCTjSRSfszu41MjeOpNAIm1Yglo=;
 b=qM3xxvG9gW7FF9apSCdJ7+meZ4b61f81bZNOEL4nE8B8j7RbaNY93Xsk9x97fMRRv6
 WvON6XvNJV+0QKlA/pvYBqPZF4uN5T9u3+sbmNGEASDKdJaDJnv9UxhTht59/bGN9RF7
 2X48W36/HjibAwbykqXrKjRxq1Rx7WnN9XcsEmb6mIljUERRuRxpoRTvUzRCzpiWOF5G
 WI6+LbxIMlYyVWc+9Gy5d3aRa27dD/Bu63QnnNMw8pE5JDiuXqFr+lAT26wnfdcO4qDy
 wzJ19LsdrBUZ7heoHE5FewOz47th1btEUERjW2XkJk+3qdHA0pIIghNqFXcp4fCamafc
 3bMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059927; x=1796664727;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0bkKz56uk8En1eADGCTjSRSfszu41MjeOpNAIm1Yglo=;
 b=IhDjtF0QhVO0l8ybRmUYG1f8KrdYmepe0ocwnIa5xk79vLxETQY1jLQgjceBbWx4i+
 wleTYqIdDsmoClLUi0jMJjJy+4KKN/sXP9s0t4EZYELCGRjWu74o/eQd93SqFgXUWKGF
 qBmg+V1YESpIq7KNhmK/T5Lydl5V9b4JQwDIdl/eXGw7GOtdq137aq6ooCh8U7P6+33A
 xjqb8Id1XEe7F28VWJgWaBpXNYIMQd3QOZsJXA4aUSt18fdHgf9oK3ECwtXA34VnluvH
 TxWRWr8RD6+yTjSJXLPsR2tE2PAnxjwnyQ/VyIXbbSkXZlvjwh9KR+4tvnW4Mzln+llt
 Gy6A==
X-Forwarded-Encrypted: i=1;
 AL+hErGf7HgxBv930fx+Ka4s/0u1/nyvVVyQ49NGiQ/+IDZeNqRVfJ9Y8UzqODrMSx2QNjiZrzeq+cCMJHs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8MNn2h5QOiE5pqUd9upN0YkR9+6JW9J5SmIfKSAdiP2gh1JXdQ
 Vsh4X33yrJ/NGMxuY1x3/T/QLEFsNo0d+JInrjf1tp5FxVzXwGeYVCY9
X-Gm-Gg: AZFdTZf3z7G7Q7bX7U3oGFWnX7cUDsbkBD16euKMW0lLx0Rsfdc7gMzW95qetMG3nrV
 9uVzVj3FB/VIUcfbdluLzaAZPIA6wMZEWnlM22jZcMRLTMj6V+pzwns8ze+1VHdesN5kqXxpEO1
 PlmLkAqpqPyMDq+Ow7HttFOfinyiAPjoIIMivIelUIYMsHIVVyOP1kUF43NRsBVPeEBP9HHbESo
 P5L+a3fSBrHvZt3PNMa6+9XqD7U/RiyBLZ+SfM5PmqeMR1a14h0mbnYCtlTZk4o5NKsB8RTQAGq
 nSzAZHWN9jUOoTIoTOqZSe0ZXzfDCLtjxJLOqazZYqESxOVti4o0x6xq7PLl7/F+i7ZjcYR5c9+
 FYK1Idu3a/0IPlOijdu02VqsQMyotqUiCnOq1Dj1RsdFAFaROuzdrsafhNM1EVB+1HMuFKy2i9d
 xFIoI4hrKaMPTsZEm/Omb6GIaHYahHwp/lGdeU+uyfTu5HiczD52zC3UG5Vmn4UQKDbs1AYwVSG
 8l9612Z0rWic1WikaAfMNtKc2ESD5BZzNrmPJQXRs5OgSGS7KYJn4OSSJd2ELYEwIgpPsSXsw75
 gv2SuAVXRAzjqLtjPTPLf9a1UlXmLeJ4tOQXYPTx24HESlSnZkb1cObhFPrkTRJnGduhaHHEWgQ
 PJ59ATiWtV+0HZuZQQjgVhaHaPtCM5ddkcIFUK1gHztLA8ruw5UX4hSkkcE+SWXu+GXXevQgQRl
 oWzZp5vr5cH0vIhthRMEkuxMgIYlrzv7EGq2mSAh44zQLtdrST1aVRBQ9zf2IW2FAWetz3AWuKH
 zC9iBB4Li5GaMsgm7jauNYs68GgBN/8wQsAHC9xAjwY
X-Received: by 2002:a05:6214:4e04:b0:920:fc07:1e4d with SMTP id
 6a1803df08f44-92134b14149mr545645956d6.43.1796059926699; 
 Mon, 30 Nov 2026 09:32:06 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net
 ([2600:4041:5046:1a00:5f0:920a:34f6:405b])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92134a2806dsm295897306d6.45.2026.11.30.09.32.05
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 09:32:06 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Akisaira <akisaira@outlook.com>, Vladyslav Tymoshchuk <tvlad744@gmail.com>,
 Val Packett <val@packett.cool>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Haitao Xu <haitao.xu@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/8] drm/msm: Attach a driver to GMU
Date: Mon, 30 Nov 2026 12:32:04 -0500
Message-ID: <20261130173204.84077-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261030-gmu-sync-state-fix-v2-0-89d3082d97af@oss.qualcomm.com>
References: <20261030-gmu-sync-state-fix-v2-0-89d3082d97af@oss.qualcomm.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on an ASUS Zenbook A16 (Glymur, Adreno X2-90), backported to
7.3.6: the GMU binds, sync_state completes for its providers, vkcube
runs, the GPU runtime-suspends, and s2idle reaches full CX/DDR collapse.

Tested-by: Jesse Casco <jesse.casco@gmail.com> # ASUS Zenbook A16 (UX3607OA)
