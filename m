Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE49B606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QR7Qjmg3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8758C10EC0E;
	Wed,  9 Dec 2026 15:51:57 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DF91112154
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 10:50:26 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so941147a12.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 02:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796813425; x=1797418225; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
 b=QR7Qjmg3Jr78ZaQgBu5M2dgW3B6+QpCFK0HYJf2zeRMirdU5ZAAx3n4HAy87UNswmA
 3FGD3NXII2o3Jg4tzgch8M96UJi5eVOemJlrZNWbkAhOfSNEnfNEp/07Xgx7IECSU+eg
 ne97FbE3XwhqZXxcZDl4ofnT6GHB9nD474/uA7Wgch1jxSScWYfVzqvx7WXeo5YsoR+V
 cPHzJjaTtqUijE5fG2P5OeTsXj4DaFUuI4gK0W56AIiwFpnirfCFPxI4cYGXBuxVQBcg
 SZ+Nle8i+3bcHQ6bEVGzW//MdSoOWPr0PxqwK8vUmeTlBDAGxQxoQxG32UWWMDi+U2o/
 TyEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796813425; x=1797418225;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
 b=p+PpY8K858Y22OyU4AZnMeyUocdsxhT5DqsAjE4HIOombwjH4lsRiLqjd2G6ctVp8w
 zS+nL5Ur0KCczho83Y0GnBI4qOKNS+BIxBfQaM0U272mS1uQRlt0y8vQveiWz3EjqmnU
 RkuFtzzQffRqzWpHXVUhDPnv3q4VeqqnvNMRecqgdJGotgDgXvI1DAE6WPC6v0Ky/oVW
 GLhlzB5PXErb7JBS55pKmv6PrwWVsK6BU9E0GJGxoI/oJrucVHSJf1DSUAHDN72Dx93e
 K+ss6mOzVMw7Rplypssfck9i0KEx2RyGh4QFbkjQw+wD7m3H6AKrDLFwfgnK0srheOE/
 7Bgw==
X-Forwarded-Encrypted: i=1;
 AL+hErF4sLD8QSOHZa7LpWuGRz3HN816iM+xjoH0H1Gm/MpS3AJzyizqYmAnZVXSm9OUqdqmchLwrd+bLh0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG6aL+F9QlOZDiXHg3f+oZtEYNcMv/3om3UsMPqn94895MLv5bj
 0mFKho/zBsieZUFhn0Rys9xhvGu6+ef4HnUGYokBHrvMJuicUc/esC8c
X-Gm-Gg: AZFdTZcxT7AGlust8dT8qa1DDkcwIk2E+LdS2YEhNsIjJII7oKVQLq8tK2YGrXNyGQ1
 5b3X4aMTjrkqLGLO53gYkfZOkRIWwxAd9utk+VuRf2nnpxQjwY4a6Dku4vnVKPYNeEIUqm5vVez
 CaNj/tUgUDTN/ejsHozV9DLPsXkSqSGtr2zzU/IFPue9zPzpcc+TO7Q01prWnYj0+kI8S9CyEZ4
 gfRIRwQWXLoaRv8YbkCT2QZO4YczmnlZgEaAvA255MT+h5017NcwX0sWs4NKTPHbv7GD/M1RpZ4
 kYxT45e7HVSg2tZEfBm3LzG8l93vTr2tSP9AkGUU2ruT1PbyvZLTClqc4Hn/R37aPAwFd6WkJ5+
 n2J4OP1yD2qwr8Icy6i+XcNbK1/G7Ta+WtNY8HD/KE/bB7jXzqD/rITH4A9dyetVIKYxn+46wj5
 abGuUG+rea8aRy/h++gWB1YSiHUulSPMg/3q9dfRAMM+fHOVzbn69xUeONGIgV7q1LzAzooRkHh
 7J8LVfl0HEKLrJSAS8lVk8PyZ/0+ulmsmmxA81hflRx/ucO9lU8NxEal3LyYjLkHRYy57+g7EAi
 ZABrTWGD0r4=
X-Received: by 2002:a05:6402:c4da:10b0:6b8:a236:2eaf with SMTP id
 4fb4d7f45d1cf-6be5d693dc6mr940694a12.1.1796813424622; 
 Wed, 09 Dec 2026 02:50:24 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be6662ec2esm626644a12.8.2026.12.09.02.50.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 02:50:24 -0800 (PST)
Message-ID: <6b193270.af959874.153afe.7563@mx.google.com>
Date: Wed, 09 Dec 2026 02:50:24 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Jianping Li <jianping.li@oss.qualcomm.com>,
 Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] misc: fastrpc: claim a reusable remote heap before
 assigning it to the DSP
In-Reply-To: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
References: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:51:56 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Konrad pointed out on v1 that Jianping's series already fixes this in
linux-next (c5e78d1c30a5 for sm8250, plus kodiak, glymur, sm8750, talos
and agatti). I missed it. Please drop this patch.

Thanks,
Vladislav
