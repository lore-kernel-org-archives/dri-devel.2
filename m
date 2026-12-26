Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23A6606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wC0b2jhM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEE4710EA83;
	Sun, 27 Dec 2026 17:20:04 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 481CF10E2D3
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 17:23:23 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1b7839816d1so4388293c88.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 09:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798305802; x=1798910602; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pEy0ZWimyIk/dUHlVW/ltYRuR79LWevzU1voOubjUTY=;
 b=wC0b2jhMaRr6zU23lAUK7g1tJNMI8/PB62sQ/o89CCsPDSQ/Nd0XC+HWGUtUegz4ed
 kVtkvFdtJoLGl4wYWetPuIOTxpCyV3GncyYSGOwirNWGehiMnjNkzHxRV4D7caS7PpHX
 NwmNR7YLxrnIGk9gk8x4ERjJzzea6/OOUy8rJ/OoXheFCjv7FhqVR8+gioJvBucYB/iX
 4qVKn51rG6gZe6kWJUwUl4pUw1Vw9dSAT5KYJAGUrkWzNizoOGGFqSMA9JGvB99BuZ81
 8MHEV3W8dxU77fPbm2ZXpkZB3ocECNmfZ5NK+XDrWEG2xAXc5oLJ3AC9iEQstU4zqoGI
 2zpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798305802; x=1798910602;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pEy0ZWimyIk/dUHlVW/ltYRuR79LWevzU1voOubjUTY=;
 b=pYE83jBtVPhOiUSPHkRqPF0g4mx4DUITG42bJRZIodVSfpv93jRmqJKQAziNBrHoBW
 nLZ0OZQ4cqXFc7fr0mfV/PrmmHpWR2yf12j0ENnXxXBr3WX/5JfaNGE0UPsZdBnKRYAL
 kZ6LVGZCrrRqX/bJHAdv0oy1vPUofVuUo18LjQdVvy62wXO4r89OhBbq0ac1hKtTVt7z
 TNFRcoINkUetfM3pXRkIIt1f2ODpGjNwfT04/BMk3mem+gOZVrI+QZ5/gbqU/or8e59+
 zgSfMOUBJIBr5Xtf0gWIJOyi3ub5C5fl26Ct3L6odSFobsTuoufVAtrRNBbv3pD5yDzD
 L/xA==
X-Forwarded-Encrypted: i=1;
 AL+hErEv7YSSzxGk8fHJAhjHwuOfjbbmSclYGjuETxOXrcrOVZ4Zzc4o1netr3NGf+QMGoZ35YlDDVwAAaQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHHn+k2s//BmWZuFKQGAqlSwBKtef1+RqReWzlJZSOQ/zUwyBem
 rFOT/e599L+6sZujo8VNOG8UUGmsNaEsAJR9VnhwfOtJzvUw4vtB6Npk
X-Gm-Gg: AZFdTZd3XgDZVYj0Gg3zvcZivgYi/exZ3wLCdoW+o3X8hTHjL6B6LT00uIXMbBIEGkr
 5Y2bqzKenYtKN5gDl3y6ulZdFn+sB3P/sqw93FvnqXgu/jM+XWWAO1k9eLQ4qBT9Xpuo37pD6ku
 PDVawe59OqspsVXm7ObB8BKuA9m+QMYuHojlS8MnhYTZIrmkucXhwdFyYMx5EKRrXEW44o0Il4b
 H8pLNrq/2kIyVICmKOhc+yEjVyTumfxO9hSla5exHjNhIgzYA3yHOoFqzMiswYtjVaGh8spWZQX
 oCqjmFEX2rc3g5nToLSVxAby1OJ28yGsPgITGp4PSDwcH6i/ZZLNLv0koQLxV+vrz5UEKeNijAo
 AmwCdLVdPJQy11M6WqlLPylpTLvZcIQKmDwCDLFrJm5nZGJa8zFIsLpGPGuj9ljhmOY4ILU2fME
 zmBHTgY2Pt88/r+AQ4TREmJru7L/RdbO2OS85bQfHbHIzgRTZxByUKuqNJTcu8tHjEdbJSNWILU
 wUGfqiCZY5FO9jvRfNBIqYav1kottYYlrNclUIPt3Icu4ON3ibBARM+v2Nha0SX5SMkbmcAo4Tp
 ZSO/bh9jTfm0aJiErEc7mC3Ng1VowzTSjjvlt3Lq4O1s0hzna0mqiI8OWnbe6ufWyBR/DlsVWl+
 omJf5tPoX3eHH3ObfAdujYdSJiFNfkwM54/EthVBGmuMvyyTg
X-Received: by 2002:a05:701a:cc4f:20b0:166:b307:5855 with SMTP id
 a92af1059eb24-1c9adab7401mr14470436c88.0.1798305802421; 
 Sat, 26 Dec 2026 09:23:22 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm70054023c88.5.2026.12.26.09.23.19
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 26 Dec 2026 09:23:22 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: rodrigo.vivi@intel.com, matthew.brost@intel.com,
 thomas.hellstrom@linux.intel.com
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/xe: use resource_size() in xe_pagemap_create()
Date: Sat, 26 Dec 2026 22:52:42 +0530
Message-ID: <20261226172315.4703-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261002080731.13992-1-sinha.aryan03@gmail.com>
References: <20261002080731.13992-1-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rodrigo, Matthew, Thomas,

 Sorry for pinging again on this one. I had sent this v2 on 2nd October with the changes
which Rodrigo suggested, but I did not get any reply after that.

It is still applying fine on next-20261221. Can you please have a look when
you get some time? If anything more is needed then please tell me, I will
send v3. Thanks & enjoy your weekend.	

Thanks,
Aryan
