Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B933C606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 12:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=M7BU3wd6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C534310E201;
	Sat,  2 Jan 2027 12:47:39 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4343210E201
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 12:47:34 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38af265f23cso20835705eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 04:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1798894053; x=1799498853; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9clbjSSVJgmjMD0KUQSENWxJZ50ZLOtrkEcxummLqyc=;
 b=M7BU3wd6b+rs2zlltoiVSG8q1GE3cWfO90/WjJ4T2BdHVCQ73KsTRXLGqx/c2HduGZ
 6Wm3ofxB7zrpyoT35Qjw0mKDiCggGka2v7TFXaJHvuAI++y80Bn73aDL/3HjgizRw/3F
 anQTLT2ih5CNis+tKxaPEpxoHnRO8A/t+dzR0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798894053; x=1799498853;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9clbjSSVJgmjMD0KUQSENWxJZ50ZLOtrkEcxummLqyc=;
 b=jjVmutrIKyPKZkN+8/NXs6RQL+KMCKzY9h6XJl//+eEdY/Ljm1zNfn9PO7GEBxi1TT
 aRzoOgLqy814Cer4Q1ouPCfLM7yfPqw+mGZdxeGAWCpOC9YPZx4Ju8WdDPZogGad1IrC
 y33Ovf/UoEElfDvXUcrOkXxqYhfd5QzZlp/QT9evnNYr7/iXXmb5nwBh3BAPQFlqh3us
 cELc72j0v1I4A39205EohLnvIpqu02JrNZCWLIqj8aRvoAyDpWzeQALre0apZ9dIQQxO
 pm7d42zPIqMtKnTRjxh0VLSDCs6qKHb7hlACUOXBbWMl2gfK62YdQeHzBs655g7WydaV
 hqIg==
X-Forwarded-Encrypted: i=1;
 AL+hErEWgu3kPbRpHa8GjYpkmf+Yt7W/dbo+iS4ZQpaaXceXF811+Yds1OFLgk1L8/bOOexx8/QBFnmQG1g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEG1d7mHxdjR1/U5YgCw151sBoezCNq25usKG6W4rURwqx65y9I
 CDs7v5SC2kEv+vQc1s4plobBSds1kdqxkvpWK7ThEOa6vUZq+0rb56YQpCFcHaFDeus=
X-Gm-Gg: AZFdTZc3C+Zfq34AkQFgecnv30hHTktdfpmRd+MWsPIA9Lx53gJrO5eJ4fZBKZlCjSE
 bq298Xaitsz47KhokCl7Ei82n5nVKxFJSL2MZX40f6O6rLlkmIk3HmaBTZJYI3y8ketMV1h/FxY
 vnBSL1MXAsogOxkKuWQkOsBCQncpCbZD059XCoYC3i5hEZ96gyejZAVxD5XwKvY5NI1hEHQJltP
 EVFr98JukQ4eOjh0amJSAv9ZN+ubalOfwXmQLBjJrBp3w7KRQP4OYqgKlq0/veG8WTafT0kEgkJ
 9DjkhpZhRNYWKfyywuUhvYp+lb+0AGub/25S4FlC4Vj6ObPdlIE55O0Xs9Bt9W/P6DzS1gvCZ4T
 qQin5Rq2vhvauGkpo4kbcHF8PUYA1DN9nTR+1leeNszBe/nigPRZ8002P9cb7Ap4cvT8MaFa6gb
 kHIaU22ieJZAEvrVJmeSygf69L9tFtH08nQccM8t5lj2AdSS1XTEyh5R9jKp6c0Z7c3Tb+PKXuX
 g0itsh5+ZtAYhZb1akf0uwxsIm/cfEJFJ+gOVaIPWI82n4TXJiA0gvWWwLmEtkcVTRTEkEuyg6k
 iF5ZQblVFAVqvQ24fTl9VW9Hrbxp9aNRXLN0E+SKwQAxKFz4uK/1g9lCgt8K8e3CKKtCtCUqHv1
 WoKYzw0qqmal1kjZe9fiL41kD2UWJ7+oO6Q==
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id
 5a478bee46e88-38b1834725fmr50752919eec.12.1798894053343; 
 Sat, 02 Jan 2027 04:47:33 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm65470810eec.17.2027.01.02.04.47.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 04:47:33 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Ross Cawston <ross@r-sc.ca>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] accel/rocket: Support standalone DPU/PPU tasks and
 pipelined workloads
Date: Sat,  2 Jan 2027 21:47:11 +0900
Message-ID: <20270102124725.22001-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260217-accel-rocket-clean-base-v1-0-d72354325a25@r-sc.ca>
References: <20260217-accel-rocket-clean-base-v1-0-d72354325a25@r-sc.ca>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ross,

Are you still planning to send a v2 of this series?

I got max pooling running on the PPU from Mesa. For that it was enough to
enable the PPU completion interrupts along with the DPU ones, without
changing the uAPI. If you don't mind, I'd like to send that as a small
patch of its own.

Thanks,
Sidong
