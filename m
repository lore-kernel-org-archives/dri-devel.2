Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32376606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 04:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=DrO6iWKd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D31710E029;
	Sun,  6 Dec 2026 04:25:51 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A152110E029
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 04:25:45 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso1205461b3a.2
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 20:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796531145; x=1797135945; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NKH6ISRtosE3JJyCEgElrrSqdzCZBTCoq85eV2nCkTw=;
 b=DrO6iWKd2VmjIbSHPlJp7NhlSJlvZQDxlwwPN3LVEH9rPqwtHwOcOzsqJH/lVjr4Cl
 wtMidmhFvdfrksHHR5jFxy/uGWLF/eSTs72P+IQDA1UE4r3YBtQ6xcd27mgWs7M9kxzV
 s96KKtC+YTnnkmDs3oIoTkCZtJ8Vp04GdzCiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796531145; x=1797135945;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NKH6ISRtosE3JJyCEgElrrSqdzCZBTCoq85eV2nCkTw=;
 b=whNMsuyL+7XJEHikpIwWe3ob82lLu3+n20npHGWNeQYLSegsAW0tNz02V6hk2k7qqI
 xaS/JqO2SKIcIW8sCw2DFqqNkVTwYoOXz187u95dU3WkPY00O1xAQyROrtpZCJA1yrBq
 a/vj2yVSqWFHJzqVgb7lslS8P9JroeztozDXvdxeX7U/a8t+kGpQw76Ull1HAtn+X52+
 aXU8+Zlz/ARN5lTonyDSokXALyUe5u0k630LCUtz9jIPP9gNp5GxyUQ8MlUxq0h8wzCC
 PoPwF6QupIyOGoJw+TghOC93uQZV2uRvEGJ9yAkDkMmAmn5Tew3E/g8upIZ4stpEsarZ
 Q61Q==
X-Forwarded-Encrypted: i=1;
 AL+hErElyQMupBChhGGtGIHKUsGWxJz/Aoa7EygZ1aF5V3lwXnPkeJS3E6Xgt8kCWFGWV/OPDUTivbvA8lQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/zgT1BdIPo8TfrU6D1tje1vh6KzJEvWJqedtQZvC3KAxxrX8l
 PUzH11QoCT2KCl++4VKNrAO6qGAyIdFaceidS5m+avzewgHQijnPq+l+hRoQgZYxlD4=
X-Gm-Gg: AZFdTZftRKJKPaPU2hXaPCQKRzUQprh3LXQN9spTl0wJyQYan7wn3P5J9QMxki2Rm/G
 UmZS7n2bo5p96qFHVFqvEytR8pUt5r7IXQ2D+02ypPMNDZPg/JPlYemyRMMsJHW3x8j7umYGF0e
 rBjRIKsNuKT9kuMYbA4IRcZp+taQ/hdeg3jWPPHLb60tUISJKLxvb0YTMwWTnUinzaaxdD/PQx6
 jZ6ovnwctm8NYUWwWF1ZR26EqFXCQ7nf3zFq8HJ9Rh4hKTT5pvgXFY+HQ6K6GQ5vENQg4r4LHVs
 zzEBOwAET3+48zC6h6w/rdUqIR6YCT1zZ5w2IMmB7+pdV+yCpqol0WrcmhkQVVNMrM7DIVhYWb2
 RlRiWkFYMaQsBKizIGAAeWzUFz3mJ+OrSe5L4QVPSk30MDyorh0dOUARNj17EUtPgfzptva1BHY
 Knc6QizalXONU4ULUpNRQRK3p0/lloUWvreJPZB+B6JfT/8xM6PcnWeqiYbiU+dQMpwaosv5qFc
 /FZghG94Xx7+WB3l1LjngV9Hh92XHPWSG7a5nhaEvgyshjLo7E11el+sK1U29pxoA7jvIV78oLr
 kC8FZJfKEix4G1F6dtp6vN4QP2MPCIoOiGHlyDom1z6XyJ6qP680KJyo3zHG3wB9Q8m29SEJOqe
 RxpIqGWK62Jak
X-Received: by 2002:a17:90b:274d:b0:3ac:7116:434a with SMTP id
 98e67ed59e1d1-3b5e06579bdmr6356912a91.15.1796531144790; 
 Sat, 05 Dec 2026 20:25:44 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d7a6b5sm16103270a91.14.2026.12.05.20.25.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 20:25:43 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>, Philipp Stanner <phasta@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
 Heiko Stuebner <heiko@sntech.de>, Gyeyoung Baek <gye976@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/2] accel/rocket: Report NPU usage through fdinfo
Date: Sun,  6 Dec 2026 13:25:30 +0900
Message-ID: <20261206042530.571378-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120141225.789350-1-sidong.yang@furiosa.ai>
References: <20261120141225.789350-1-sidong.yang@furiosa.ai>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tomeu,

Gentle ping on this series. Both patches have been reviewed and still
apply to drm-misc-next.

If 2/2 looks fine to you, could you take both through drm-misc-next?

Thanks,
Sidong
